

#include <string>
#include <numeric>

#include <opencv2/opencv.hpp>
#include <string>
#include <thread>
#include <vector>

#include "vart/runner_ext.hpp"

/* header file for Vitis AI unified API */
#include <vart/mm/host_flat_tensor_buffer.hpp>
#include <vart/runner.hpp>
#include <xir/graph/graph.hpp>
#include <xir/tensor/tensor.hpp>
#include <xir/util/data_type.hpp>


#include "vai_benchmark.h"


using namespace std;
using namespace cv;



static uint64_t framesProcessed = 0;


uint64_t get_framesProcessed(void)
{
	return framesProcessed;
}

// fix_point to scale for input tensor
static float get_input_scale(const xir::Tensor* tensor) {
	int fixpos = tensor->template get_attr<int>("fix_point");
	return std::exp2f(1.0f * (float)fixpos);
}

// fix_point to scale for output tensor
static float get_output_scale(const xir::Tensor* tensor) {
	int fixpos = tensor->template get_attr<int>("fix_point");
	return std::exp2f(-1.0f * (float)fixpos);
}


void modelInfo(vart::Runner* runner)
{
	auto outputTensors = runner->get_output_tensors();
	auto inputTensors = runner->get_input_tensors();

	cout << "Model info" << endl;
	cout << "Input Tensor name: " << inputTensors[0]->get_name() << endl;
	cout << "Input Tensor elements: " << inputTensors[0]->get_element_num() << endl;
	cout << "Input Tensor Shape: [ ";

	auto shape_in = inputTensors[0]->get_shape();
	for(auto dims: shape_in) {
		cout << dims << " " ;
	}
	cout << " ] " << endl;

	cout << "Input Scale: " << get_input_scale(inputTensors[0]) << endl;

	cout << "Output Tensor name: " << outputTensors[0]->get_name() << endl;
	cout << "Output Tensor elements: " << outputTensors[0]->get_element_num() << endl;
	cout << "Output Tensor Shape: [ ";

	auto shape_out = outputTensors[0]->get_shape();
	for(auto dims: shape_out) {
		cout << dims << " " ;
	}
	cout << " ] " << endl;

	cout << "Output Scale: " << get_output_scale(inputTensors[0]) << endl << endl;

}


// preprocessing for resnet50
static void setImageBGR(const cv::Mat& image, void* data, float scale) {
	// mean value and scale are model specific, we need to check the
	// model to get concrete value. For resnet50, they are {104, 107, 123}
	signed char* data1 = (signed char*)data;
	int c = 0;
	for (auto row = 0; row < image.rows; row++) {
		for (auto col = 0; col < image.cols; col++) {
			auto v = image.at<cv::Vec3b>(row, col);
			// substract mean value and times scale;
			auto B = (float)v[0];
			auto G = (float)v[1];
			auto R = (float)v[2];
			auto nB = (B - 104.0f) * scale;
			auto nG = (G - 107.0f) * scale;
			auto nR = (R - 123.0f) * scale;
			nB = std::max(std::min(nB, 127.0f), -128.0f);
			nG = std::max(std::min(nG, 127.0f), -128.0f);
			nR = std::max(std::min(nR, 127.0f), -128.0f);
			data1[c++] = (int)(nB);
			data1[c++] = (int)(nG);
			data1[c++] = (int)(nR);
		}
	}
}



string predict(const vector<float> &softmax)
{
	const vector<string> mnist_classes = {
#include "word_list.inc"
	};

	auto it = std::max_element(softmax.begin(), softmax.end());
	int index = std::distance(softmax.begin(), it);

	string predict = mnist_classes.at(index);

	return predict.substr(0, predict.length()-1);
}



// resize input image if necessary
static cv::Mat preprocess_image(cv::Mat input_image, cv::Size size) {
	cv::Mat image;

	// resize it if size is not match
	if (size != input_image.size()) {
		cv::resize(input_image, image, size);
	} else {
		image = input_image;
	}
	return image;
}


static std::vector<float> softmax(const std::vector<float>& input) {
	auto output = std::vector<float>(input.size());
	std::transform(input.begin(), input.end(), output.begin(), expf);
	auto sum = std::accumulate(output.begin(), output.end(), 0.0f, std::plus<float>());
	std::transform(output.begin(), output.end(), output.begin(),
			[sum](float v) { return v / sum; });
	return output;
}


static std::vector<float> convert_fixpoint_to_float(
		vart::TensorBuffer* tensor_buffer, float scale, int batch_idx)
{
	uint64_t data = 0u;
	size_t size = 0u;
	//Note: {batch_idx, 0, 0, 0} needs to match the output vector of your model
	std::tie(data, size) = tensor_buffer->data(std::vector<int>{batch_idx, 0, 0, 0});

	signed char* data_c = (signed char*)data;

	auto ret = std::vector<float>(size);

	transform(data_c, data_c + size, ret.begin(),
			[scale](signed char v) { return ((float)v) * scale; });

	return ret;
}



int vai_worker(struct resnetData *data)
{
	pthread_setname_np(pthread_self(), __FUNCTION__ );

	bool allImageProcessed = false;

	//  create dpu runner
	auto graph = xir::Graph::deserialize(data->modelPath);
	auto root = graph->get_root_subgraph();
	xir::Subgraph* subgraph = nullptr;

	for (auto c : root->children_topological_sort()) {
		CHECK(c->has_attr("device"));
		if (c->get_attr<std::string>("device") == "DPU") {
			subgraph = c;
			break;
		}
	}

	auto attrs = xir::Attrs::create();

	std::unique_ptr<vart::RunnerExt> runner =
			vart::RunnerExt::create_runner(subgraph, attrs.get());

	modelInfo(runner.get());

	// get input & output tensor buffers
	auto input_tensor_buffers = runner->get_inputs();
	auto output_tensor_buffers = runner->get_outputs();
	CHECK_EQ(input_tensor_buffers.size(), 1u) << "only support resnet50 model";
	CHECK_EQ(output_tensor_buffers.size(), 1u) << "only support resnet50 model";

	// get input_scale & output_scale
	auto input_tensor = input_tensor_buffers[0]->get_tensor();
	auto input_scale = get_input_scale(input_tensor);

	auto output_tensor = output_tensor_buffers[0]->get_tensor();
	auto output_scale = get_output_scale(output_tensor);

	auto batch = input_tensor->get_shape().at(0);
	auto height = input_tensor->get_shape().at(1);
	auto width = input_tensor->get_shape().at(2);
	auto colors = input_tensor->get_shape().at(3);

//	for (auto i = 0; i < (int)data->ImageData.size(); i++) {
//		auto element = &data->ImageData.at(i);
//
//		Mat img = preprocess_image(element->image,
//				cv::Size(width, height));
//
//		element->imagePreProc = new uint8_t(batch*height*width*colors);
//
//		setImageBGR(img, (void*)element->imagePreProc , input_scale);
//	}

	// loop for running input images
	while(1) {
		for (auto i = 0; i < (int)data->ImageData.size(); i += batch)
		{
			auto run_batch = std::min(((int)data->ImageData.size() - i), batch);
			auto images = std::vector<cv::Mat>(run_batch);

			// preprocessing
			uint64_t data_in = 0u;
			size_t size_in = 0u;
			// batch size usually 1.
			for (auto batch_idx = 0; batch_idx < run_batch; ++batch_idx) {
			//  image resize if necessary

				auto element = &data->ImageData.at(i + batch_idx);

				images[batch_idx] = preprocess_image(element->image,
						cv::Size(width, height));

				// set the input image and preprocessing, check that number of arguments matches your model
				std::tie(data_in, size_in) =
						input_tensor_buffers[0]->data(std::vector<int>{batch_idx, 0, 0, 0});
				CHECK_NE(size_in, 0u);
				setImageBGR(images[batch_idx], (void*)data_in, input_scale);
			}

			// sync data for input
			for (auto& input : input_tensor_buffers) {
				input->sync_for_write(0, input->get_tensor()->get_data_size() /
						input->get_tensor()->get_shape()[0]);
			}

			// Once we have processed all images we stay in this loop
			// to show the DPU performance we stay in this loop to avoid pre and post processing
			do {
				// start the dpu
				auto v = runner->execute_async(input_tensor_buffers, output_tensor_buffers);
				auto status = runner->wait((int)v.first, -1);
				CHECK_EQ(status, 0) << "failed to run dpu";
				framesProcessed++;
			} while(allImageProcessed);

			// sync data for output
			for (auto& output : output_tensor_buffers) {
				output->sync_for_read(0, output->get_tensor()->get_data_size() /
						output->get_tensor()->get_shape()[0]);
			}


			for (auto batch_idx = 0; batch_idx < run_batch; ++batch_idx)
			{
				vart::TensorBuffer* tensor_buffer = output_tensor_buffers[0];


				auto softmax_input =
						convert_fixpoint_to_float(tensor_buffer, output_scale, batch_idx);

				auto softmax_output = softmax(softmax_input);

				auto element = &data->ImageData.at(i + batch_idx);

				element->predicted = predict(softmax_output);
			}
		}

		allImageProcessed = true;
	}
	return 0;
}

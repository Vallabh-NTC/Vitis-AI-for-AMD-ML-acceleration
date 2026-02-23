/*******************************************************************************
*                        COPYRIGHT (C) Avnet Silica  2023                      *
*                               All rights reserved                            *
********************************************************************************

         Project: Demo design for GStreamer and the AMD VART Library.
                  A resnet50 model, generated with Vitis AI tools, is 
                  processed by the DPU.
                  When the application starts images are loaded
                  from a folder and continously processed. The output image as
                  with the prediction and some statistics are compressed using
                  a software jpeg encoder and streamed to a UDP port 

            Date: 2023-09-26

          Author: Marco Höfle
                  marco.hoefle@avnet.eu

         License: Licensed under the Apache License, Version 2.0
                  (the "License"); you may not use this file except in 
                  compliance with the License. You may obtain a copy of 
                  the License at

                  http://www.apache.org/licenses/LICENSE-2.0

                  Unless required by applicable law or agreed to in writing,
                  software distributed under the License is distributed on an
                  "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND,
                  either express or implied. See the License for the specific 
                  language governing permissions and limitations under the
                  License.

*******************************************************************************/


#include <unistd.h>

#include <cassert>
#include <iostream>
#include <string>
#include <fstream>
#include <vector>
#include <thread>
#include <cmath>
#include <algorithm>


#include <opencv2/opencv.hpp>

#include "gstPipeline.h"
#include "vai_benchmark.h"
#include "utils.h"


using namespace std;
using namespace cv;



const string baseImagePath = "/usr/share/avs/resnet50/images/";
const string modelPath = "/usr/share/avs/resnet50/resnet50.xmodel";
const string logoPath = "/usr/share/avs/resnet50/logo.jpg";
const string bgPath = "/usr/share/avs/resnet50/bg.jpg";
const string pipePath = "/usr/share/avs/resnet50/pipe.txt";
const string targetIP = "192.168.181.1";

const bool rotateOut = true;


void initFrame(Frame *frame)
{
	*frame->image = cv::Mat::ones(cv::Size(frame->image->cols, frame->image->rows), CV_8UC3);
	frame->image->setTo(Scalar(255, 255, 255));

	std::string image_path = samples::findFile(bgPath);
        Mat img = imread(image_path, IMREAD_COLOR);
	*frame->image = img;
}

void clearImage(Frame *frame)
{
}



void textOverlay(Frame *frame)
{
	int x=20;
	int y=20;
	const int dy=20;
	Scalar color = Scalar(0, 0, 0);
	vector<String> txt;

	int frameCount = get_framesProcessed();
	float fps, cpuUtil;

	getStatistics(frameCount, &fps, &cpuUtil);

	//txt.push_back("DPU frame count: " + to_string((int)frameCount));
	//txt.push_back("DPU fps: " + to_string((int)fps));
	txt.push_back("CPU util: " + to_string((int)cpuUtil/4) + "%");

	for(auto txtLine: txt)
	{
		cv::putText(*frame->image, txtLine,
				Point(x, y), FONT_HERSHEY_SIMPLEX, 2, color, 2, cv::LINE_AA);
		y+=dy;
	}

	txt.clear();
}

string getSubstring(const string& str) {
	//Find the position of the first comma
	size_t commaPos = str.find(',');

	if (commaPos != string::npos) {
		// Extract substring up to the first comma
		return str.substr(0, commaPos);
	} else {
		// Return the whole string if no comma is found
		return str;
	}
}

void imageOverlay(Frame *frame, struct resnetData *data)
{
	Scalar color = Scalar(0, 0, 0);
	Mat &img_big = *frame->image;
	//static int i; //rand;
	int index = rand() % data->ImageData.size();
	auto element = data->ImageData.at(index);

	int sizex = 320 * 2;
	int sizey = 320 * 2;


	Mat text_img = cv::Mat::ones(cv::Size(sizex, sizey), CV_8UC3);
	text_img.setTo(Scalar(255, 255, 255));

	std::string pred = getSubstring(element.predicted);
	//std::cout << element.predicted << " " << element.path << std::endl;
	
	cv::putText(text_img, pred, Point(0, 150), FONT_HERSHEY_SIMPLEX, 2, color, 2, cv::LINE_AA); //bottom left corner?

	

	if(rotateOut) {
		cv::rotate(text_img, text_img, cv::ROTATE_90_COUNTERCLOCKWISE);
	}

	text_img.copyTo(img_big(cv::Rect(1280, 98, text_img.cols, text_img.rows)));







	Mat img_small;

	int sizeimg_y = 320 * 2;


	const cv::Size size(sizex, sizeimg_y);
	//TODO: aspect RATIO?
	cv::resize(element.image, img_small, size);


	if(rotateOut) {
		cv::rotate(img_small, img_small, cv::ROTATE_90_COUNTERCLOCKWISE);
	}





	//img_small.copyTo(img_big(cv::Rect(frame->image->cols / 2 - sizex / 2, frame->image->rows / 2 - sizey / 2, img_small.cols, img_small.rows)));
	img_small.copyTo(img_big(cv::Rect(176, 98, img_small.cols, img_small.rows)));


	//text


	//clear box and rotate?
	//int x = frame->image->cols / 2 - sizex / 2;
	//int y = frame->image->rows / 2 + sizey / 2 + 100 ;
	//
	//
	//rotated version
	//int x = frame->image->cols / 2 + sizex / 2 + 100; //100 points right of image
	//int y = frame->image->rows / 2 + sizey / 2; //vertical center of image

	//Mat &img = *frame->image;
	//cv::String text = element.predicted;
	//const int fontFace = cv::FONT_HERSHEY_SIMPLEX;
	//const double fontScale = 2;
	//const int thickness = 2;

	//int baseline = 0;
	//cv::Size textSize = cv::getTextSize(text, fontFace, fontScale, thickness, &baseline);
	//baseline += thickness;

	//cv::Point textCenter((img.cols - textSize.width) / 2, (img.rows + textSize.height) / 2);
	////std::cout << "textCenter: " << textCenter << std::endl;

	//cv::Mat3b imgTxt = cv::Mat3b::zeros(img.size());
	//cv::putText(imgTxt, text, textCenter, fontFace, fontScale, cv::Scalar(0,0,255), thickness, 8);

	//cv::Mat1f rotate = cv::Mat1f::zeros(2,3);
	//const double angle = -M_PI / 2.0;

	//cv::Point textOrg(x, y);

	//rotate(0,0) = std::cos(angle); rotate(0,1) = -std::sin(angle); rotate(0,2) = textOrg.x - textCenter.y;
	//rotate(1,0) = std::sin(angle); rotate(1,1) =  std::cos(angle); rotate(1,2) = textOrg.y + textCenter.x;
	////std::cout << "rotate: " << rotate << std::endl;
	//cv::Mat3b imgDst;
	//cv::warpAffine(imgTxt, imgDst, rotate, imgTxt.size());

	//cv::Mat3b imgWithCap = img + imgDst;

}


void frameAssembly(struct resnetData *data)
{
	pthread_setname_np(pthread_self(), __FUNCTION__);

//	for (auto & element : data->ImageData)
//	{
//		cout << element.path << endl;
//	}

	//uahhh: We have a startup problem here, thread startup order create segfault!!!
	sleep(5);

	Frame *publicFrame = getPublicFrame();
	initFrame(publicFrame);
	while(publicFrame->initalised == false);

	int i = 0;
	int slowFrame = 3; //4 sek
	int seq = (slowFrame + 25 * slowFrame) / 2;
	bool dirUp = true;

	while(1) {
		auto currentTime = std::chrono::steady_clock::now();
		if(i == seq){
			dirUp = false;
		}
		if(i == 0){
			dirUp = true;
		}

		if(dirUp) {
			i++;
		}
		else {
			i--;
		}

		//we aim for 25fps which means


		long minimum = 1000 / 50; //25 fps
		float x = i;
		//long nextWait = std::max( long(std::pow(0.7, x) * 1500), minimum);
		long nextWait = std::max( long ((i <= (slowFrame/2)) ? 1000 : 0), minimum); //5000
		auto targetTime = currentTime + std::chrono::milliseconds{nextWait};


		//std::cout << nextWait << "\n";

		//textOverlay(publicFrame);

		imageOverlay(publicFrame, data);
	

		while(!publicFrame->lock.try_lock()) {
			auto currentTime2 = std::chrono::steady_clock::now();
			auto targetTime2 = currentTime2 + std::chrono::milliseconds{2};
			this_thread::sleep_until(targetTime2);
		}
		Mat &img_big = *publicFrame->image_draw;
		publicFrame->image->copyTo(img_big);
		publicFrame->lock.unlock();

		auto currentTime2 = std::chrono::steady_clock::now();
		//std::cout << "Time difference = " << std::chrono::duration_cast<std::chrono::microseconds>(currentTime -  currentTime2).count() << "[µs]" << std::endl;

		this_thread::sleep_until(targetTime);
	}
}


int main()
{
	struct resnetData resnetData;

	checkFile(pipePath);
	std::ifstream t(pipePath);
	std::stringstream buffer;
	buffer << t.rdbuf();
	std::string str = buffer.str();

	struct gst_config gstConfig = {
		.logo_path = logoPath.c_str(),
		.pipe_str = str.c_str(),
		.udp_port = 5000,
		.width = 1920,
		.height = 1080,
		.fps = 50
	};

	checkFile(modelPath);
	checkFile(logoPath);

	resnetData.modelPath = modelPath;
	resnetData.sourceImageDir = baseImagePath;

	if(loadImages(&resnetData) == 0) {
		std::cout <<  " No Images could be loaded!" << std::endl;
		exit(1);
	}

	thread thd_workFrameAssembly(frameAssembly, &resnetData);

	thread thd_vai_worker(vai_worker, &resnetData);

	gstPipelineInit(&gstConfig);
}

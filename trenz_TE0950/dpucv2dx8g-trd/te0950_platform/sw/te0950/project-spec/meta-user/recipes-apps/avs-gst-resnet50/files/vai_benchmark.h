

#ifndef __VAIBENCHMARK_H__
#define __VAIBENCHMARK_H__

#include <string>

#include <opencv2/opencv.hpp>


class DataElement {
public:
	std::string path;
	cv::Mat image;
	std::string predicted;
	uint8_t *imagePreProc;
};

struct resnetData {
	std::string modelPath;
	std::string sourceImageDir;
	std::vector<DataElement> ImageData;
};


int vai_worker(struct resnetData *data);

uint64_t get_framesProcessed(void);


#endif


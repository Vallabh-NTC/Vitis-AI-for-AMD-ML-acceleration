
#ifndef SRC_UTILS_HPP_
#define SRC_UTILS_HPP_

// due to truct resnetData
#include "vai_benchmark.h"

void checkFile(const std::string name);
void getStatistics(const int frameCount, float *fps, float *cpuUtil);
int loadImages(struct resnetData *data);

#endif

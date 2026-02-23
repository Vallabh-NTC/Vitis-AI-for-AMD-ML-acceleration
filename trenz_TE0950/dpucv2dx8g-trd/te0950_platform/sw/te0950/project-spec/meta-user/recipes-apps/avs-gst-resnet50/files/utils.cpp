/**
Filename: utils.cpp
Version: 0.0
Package: Avnet Silica TuxVision Demo Package
Description: Helper functions

Copyright (c) 2020 Avnet EMG GmbH, all rights reserved
For questions please contact Avnet Silica at sas@avnet.eu.

This file is subject to the terms and conditions defined in the
"Avnet Silica TuxVision Demo Design Evaluation Frame Agreement".
 If you have not concluded the above said valid agreement and hence
you are not the intended recipient of the file, you are hereby
notified that any usage, disclosing, copying, distributing or
taking any action in reliance on the contents of this file is
strictly prohibited and you are urged to immediately contact us
via sas@avnet.eu.
 */


#include <cstddef>
#include <iostream>

#include <sys/time.h>
#include <sys/stat.h>
#include <dirent.h>
#include <string>

#include <sys/resource.h>

#include "vai_benchmark.h"


int fileExist(const char *name)
{
	struct stat buffer;
	return (stat (name, &buffer) == 0);
}

void checkFile(const std::string name)
{
	if(!fileExist(name.c_str())) {
		std::cout << name << " doesn't exist!" << std::endl;
		exit(1);
	}
}


void getStatistics(const int frameCount, float *fps, float *cpuUtil)
{
	static struct timeval tv[2] = {0};
	float elapsed_sec = 0.0;
	float elapsedCpuUsageSec = 0.0;
	static struct rusage usage[2] = {0};
	static int prevFrameCount = 0;

	gettimeofday(&tv[0], NULL);
	elapsed_sec =
			(float) (tv[0].tv_sec - tv[1].tv_sec) +
			(float) ((tv[0].tv_usec - tv[1].tv_usec) / 1000000.0);

	tv[1] = tv[0];

	getrusage(RUSAGE_SELF, &usage[0]);

	// adding elapsed user time and system time
	elapsedCpuUsageSec =
			(float) (usage[0].ru_utime.tv_sec - usage[1].ru_utime.tv_sec) +
			(float) ((usage[0].ru_utime.tv_usec - usage[1].ru_utime.tv_usec) / 1000000.0) +
			(float) (usage[0].ru_stime.tv_sec - usage[1].ru_stime.tv_sec) +
			(float) ((usage[0].ru_stime.tv_usec - usage[1].ru_stime.tv_usec) / 1000000.0);

	usage[1] = usage[0];
	*cpuUtil = 100.0 * elapsedCpuUsageSec/elapsed_sec;


	*fps = (float) (frameCount - prevFrameCount) / elapsed_sec;
	prevFrameCount = frameCount;
}


int loadImages(struct resnetData *data)
{
	data->ImageData.clear();
	struct dirent **namelist;
	

	/*Check if path is a valid directory path. */
	struct stat s;
	lstat(data->sourceImageDir.c_str(), &s);
	if (!S_ISDIR(s.st_mode)) {
		fprintf(stderr, "Error: %s is not a valid directory!\n", data->sourceImageDir.c_str());
		exit(1);
	}

	int n = scandir(data->sourceImageDir.c_str(), &namelist, NULL, alphasort);
	if (n == -1) {
		fprintf(stderr, "Error: Open %s path failed.\n", data->sourceImageDir.c_str());
		exit(1);
	}

	for (int i = 0; i < n; i++) {
		struct dirent *entry = namelist[i];
		if (entry->d_type == DT_REG || entry->d_type == DT_UNKNOWN) {
			std::string name = entry->d_name;
			std::string ext = name.substr(name.find_last_of(".") + 1);

			if ((ext == "JPEG") || (ext == "jpeg") || (ext == "JPG") ||
					(ext == "jpg") || (ext == "PNG") || (ext == "png"))
			{
				DataElement new_element;
				new_element.path = data->sourceImageDir + name;
				new_element.image = cv::imread(new_element.path);
				data->ImageData.push_back(new_element);
			}
		}
	}

	return data->ImageData.size();
}


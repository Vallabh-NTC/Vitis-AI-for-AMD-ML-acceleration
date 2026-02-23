#ifndef __GSTPIPELINE_H__
#define __GSTPIPELINE_H__

#include <mutex>

using namespace cv;



struct gst_config
{
	const char *logo_path;
	const char *pipe_str;
	int udp_port;
	int width;
	int height;
	int fps;
};


class Frame {
private:

public:
	Frame();
	~Frame();
	bool initalised;
	bool updated;
	std::mutex lock;
	Mat *image;
	Mat *image_draw;
	uint64_t count;
	void init(int width, int heigth);
};

Frame *getPublicFrame(void);

int gstPipelineInit(void *arg);

#endif

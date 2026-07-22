module engine::platform::time;

import sdl;
import std::io;

struct Time
{
	float delta;
	double last;

	float fps;
	int frames;
	double fps_timer;
}

fn double current_seconds()
{
	return (double)sdl::getTicks() / 1000.0;
}

fn Time time_create()
{
	return
	{
		.delta = 0,
		.last = current_seconds(),

		.fps = 0,
		.frames = 0,
		.fps_timer = 0
	};
}

fn void Time.update(&self)
{
	double current = current_seconds();

	self.delta = (float)(current - self.last);
	self.last = current;

	self.frames++;
	self.fps_timer += self.delta;

	if(self.fps_timer >= 1.0)
	{
		self.fps = (float)(self.frames / self.fps_timer);

		// io::printfn("FPS: %d", (int)self.fps);

		self.frames = 0;
		self.fps_timer = 0;
	}
}
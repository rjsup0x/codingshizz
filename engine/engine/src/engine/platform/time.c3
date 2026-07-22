module engine::platform::time;

import sdl;

struct Time
{
	float delta;
	double last;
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
		.last = current_seconds()
	};
}

fn void Time.update(&self)
{
	double current = current_seconds();

	self.delta =(float)(current - self.last);

	self.last = current;
}
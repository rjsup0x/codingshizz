module engine::platform::input;

import sdl;

struct Input
{
	bool quit;
	bool[512] keys;

	float mouse_x;
	float mouse_y;

	float mouse_delta_x;
	float mouse_delta_y;
}

fn Input input_create()
{
	sdl::setRelativeMouseMode(true);

	return {
		.quit = false,
		.mouse_delta_x = 0,
		.mouse_delta_y = 0
	};
}

fn void Input.update(&self)
{
	self.mouse_delta_x = 0;
	self.mouse_delta_y = 0;

	sdl::Event event;

	while(sdl::pollEvent(&event)) {
		switch (event.type) {
			case sdl::EventType.QUIT:
			{
				self.quit = true;
				break;
			}

			// check for exit key (esc)
			case sdl::EventType.KEYDOWN:
			{
				self.keys[(int)event.key.keysym.scancode] = true;

				if (event.key.keysym.scancode == sdl::Scancode.ESCAPE)
				{
					self.quit = true;
				}

				break;
			}

			case sdl::EventType.KEYUP:
			{
				self.keys[(int)event.key.keysym.scancode] = false;
				break;
			}

			// if mouse is moving
			case sdl::EventType.MOUSEMOTION:
			{
				self.mouse_delta_x =
					(float)event.motion.xrel;

				self.mouse_delta_y =
					(float)event.motion.yrel;

				break;
			}
		}
	}
}
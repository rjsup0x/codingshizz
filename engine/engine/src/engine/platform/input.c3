module engine::platform::input;

import sdl;

struct Input
{
	bool quit;
	bool[512] keys;
}

fn Input input_create()
{
	return {
		.quit = false
	};
}

fn void Input.update(&self)
{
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
		}
	}
}
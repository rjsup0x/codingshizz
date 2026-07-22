module engine::platform::window;

import sdl;

import std::io;

import engine::graphics::gl;
import engine::graphics::gl_loader;

struct Window
{
    sdl::Window* handle;
    sdl::GLContext context;
    int width;
    int height;
}

fn Window window_create(char* title, int width, int height)
{
    sdl::init((uint)sdl::WindowFlags.OPENGL);

    // Request OpenGL 3.3 Core profile
    sdl::glSetAttribute(sdl::GLattr.GL_CONTEXT_MAJOR_VERSION, 3);
    sdl::glSetAttribute(sdl::GLattr.GL_CONTEXT_MINOR_VERSION, 3);
    sdl::glSetAttribute(sdl::GLattr.GL_CONTEXT_PROFILE_MASK, (int)sdl::GLProfile.CORE);

    sdl::Window* window = sdl::createWindow(
            title,
			// center window on center of my window
        	sdl::WINDOWPOS_CENTERED_MASK,
            sdl::WINDOWPOS_CENTERED_MASK,
            width,
            height,
            (int)sdl::WindowFlags.OPENGL
    );

    if (window == null)
    {
        io::printn("Error creating Window");
    }

    sdl::GLContext context = sdl::glCreateContext(window);

    if (!gl_loader::load())
    {
        io::printn("Error creating GL context");
    }

	gl::glEnable(gl::DEPTH_TEST);

    return {
        .handle = window,
        .context = context,
        .width = width,
        .height = height,
    };
}

fn void Window.swap_buffers(&self)
{
    sdl::glSwapWindow(self.handle);
}

fn void Window.destroy(&self)
{
    sdl::glDeleteContext(self.context);
    sdl::destroyWindow(self.handle);
    sdl::quit();
}
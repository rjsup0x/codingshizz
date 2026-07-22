module engine::assets::shader_loader;

import engine::renderer::shader;

import std::io;

import sdl;


fn char* load_text(char* path)
{
	usz size = 0;


	char* data =
		(char*)sdl::loadFile(
			path,
			&size
		);


	return data;
}



fn Shader load_shader(
	char* vertex_path,
	char* fragment_path)
{

	char* vertex =
		load_text(vertex_path);


	char* fragment =
		load_text(fragment_path);


	io::printf("Loaded vertex from: %s and fragment from: %s\n", vertex_path, fragment_path);

	if(vertex == null || fragment == null)
	{
		 io::printf("Failed loading shader:\n  %s\n  %s\n", vertex_path, fragment_path);
		return {};
	}



	return shader::shader_create(
		vertex,
		fragment
	);
}
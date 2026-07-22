module engine::assets::shader_loader;

import engine::renderer::shader;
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



	if(vertex == null || fragment == null)
	{
		return {};
	}



	return shader::shader_create(
		vertex,
		fragment
	);
}
module engine::renderer::shader;

import engine::graphics::gl;

struct Shader
{
	uint id;
}

fn Shader shader_create(char* vertex_source, char* fragment_source)
{

	uint vertex = gl::glCreateShader(gl::VERTEX_SHADER);

	gl::glShaderSource(vertex, 1, &vertex_source, null);

	gl::glCompileShader(vertex);

	uint fragment = gl::glCreateShader(gl::FRAGMENT_SHADER);

	gl::glShaderSource(fragment, 1, &fragment_source, null);

	gl::glCompileShader(fragment);

	uint program = gl::glCreateProgram();

	gl::glAttachShader(program, vertex);

	gl::glAttachShader(program, fragment);

	gl::glLinkProgram(program);

	gl::glDeleteShader(vertex);

	gl::glDeleteShader(fragment);

	return
	{
		.id = program
	};
}

fn void Shader.use(&self)
{
	gl::glUseProgram(self.id);
}


fn void Shader.set_mat4(&self, char* name, float* data)
{
	int location = gl::glGetUniformLocation(self.id, name);

	gl::glUniformMatrix4fv(location, 1, false, data);
}

fn void Shader.set_vec3(&self, char* name, float x, float y, float z)
{
	int location = gl::glGetUniformLocation(self.id, name);

	gl::glUniform3f(location, x, y, z);
}

fn void Shader.set_int(&self, String name, int value)
{
    int location = gl::glGetUniformLocation(self.id, name);
    gl::glUniform1i(location, value);
}

fn void Shader.set_float(&self, char* name, float value)
{
    int location = gl::glGetUniformLocation(
        self.id,
        name
    );

    gl::glUniform1f(
        location,
        value
    );
}
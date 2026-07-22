module engine::graphics::mesh;

import engine::graphics::gl;

struct Mesh
{
	uint vao;
	uint vbo;
	uint ebo;
	int index_count;
}

fn Mesh mesh_create(float[] vertices, uint[] indices)
{
	uint vao;
	uint vbo;
	uint ebo;

	gl::glGenVertexArrays(1, &vao);

	gl::glGenBuffers(1, &vbo);

	gl::glGenBuffers(1, &ebo);

	gl::glBindVertexArray(vao);

	//
	// VERTEX BUFFER
	//
	gl::glBindBuffer(gl::ARRAY_BUFFER, vbo);

	gl::glBufferData(gl::ARRAY_BUFFER, (long)(vertices.len * 4), &vertices[0], gl::STATIC_DRAW);

	//
	// INDEX BUFFER
	//
	gl::glBindBuffer(gl::ELEMENT_ARRAY_BUFFER, ebo);

	gl::glBufferData(gl::ELEMENT_ARRAY_BUFFER, (long)(indices.len * 4), &indices[0], gl::STATIC_DRAW);

	//
	// POSITION
	//
	// vec3
	// location 0
	//
	gl::glVertexAttribPointer(0, 3, gl::FLOAT, false, 20, null);

	gl::glEnableVertexAttribArray(0);

	//
	// UV
	//
	// vec2
	// location 1
	//
	gl::glVertexAttribPointer(1, 2, gl::FLOAT, false, 20, (void*)12);

	gl::glEnableVertexAttribArray(1);

	gl::glBindVertexArray(0);

	return {
		.vao = vao,
		.vbo = vbo,
		.ebo = ebo,
		.index_count = (int)indices.len
	};
}
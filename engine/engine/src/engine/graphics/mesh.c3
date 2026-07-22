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


	//
	// CREATE BUFFERS
	//

	gl::glGenVertexArrays(
		1,
		&vao
	);

	gl::glGenBuffers(
		1,
		&vbo
	);

	gl::glGenBuffers(
		1,
		&ebo
	);



	//
	// VAO
	//

	gl::glBindVertexArray(vao);



	//
	// VERTEX BUFFER
	//

	gl::glBindBuffer(
		gl::ARRAY_BUFFER,
		vbo
	);


	gl::glBufferData(
		gl::ARRAY_BUFFER,
		(long)(vertices.len * 4),
		&vertices[0],
		gl::STATIC_DRAW
	);



	//
	// INDEX BUFFER
	//

	gl::glBindBuffer(
		gl::ELEMENT_ARRAY_BUFFER,
		ebo
	);


	gl::glBufferData(
		gl::ELEMENT_ARRAY_BUFFER,
		(long)(indices.len * 4),
		&indices[0],
		gl::STATIC_DRAW
	);



	//
	// VERTEX FORMAT
	//
	// float layout:
	//
	// 0  position.x
	// 1  position.y
	// 2  position.z
	//
	// 3  uv.x
	// 4  uv.y
	//
	// 5  normal.x
	// 6  normal.y
	// 7  normal.z
	//
	//


	//
	// POSITION
	//
	// location 0
	// vec3
	//

	gl::glVertexAttribPointer(
		0,
		3,
		gl::FLOAT,
		false,
		32,
		null
	);

	gl::glEnableVertexAttribArray(0);



	//
	// UV
	//
	// location 1
	// vec2
	//

	gl::glVertexAttribPointer(
		1,
		2,
		gl::FLOAT,
		false,
		32,
		(void*)12
	);

	gl::glEnableVertexAttribArray(1);



	//
	// NORMAL
	//
	// location 2
	// vec3
	//

	gl::glVertexAttribPointer(
		2,
		3,
		gl::FLOAT,
		false,
		32,
		(void*)20
	);

	gl::glEnableVertexAttribArray(2);



	//
	// UNBIND
	//

	gl::glBindVertexArray(0);



	return
	{
		.vao = vao,
		.vbo = vbo,
		.ebo = ebo,
		.index_count = (int)indices.len
	};
}
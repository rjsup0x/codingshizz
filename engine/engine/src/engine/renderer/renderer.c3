module engine::renderer::renderer;

import engine::graphics::gl;

import engine::core::game_object;
import engine::core::mat4;

import engine::renderer::camera;
import engine::renderer::shader;
import engine::renderer::material;
import engine::renderer::mesh_renderer;

struct Renderer
{
	int draw_calls;
	int triangles;
}

fn Renderer renderer_create()
{
	gl::glEnable(gl::DEPTH_TEST);

	return {
		.draw_calls = 0,
		.triangles = 0
	};
}

fn void Renderer.begin(&self)
{
	self.draw_calls = 0;

	self.triangles = 0;

	gl::glClearColor(0.1, 0.1, 0.15, 1.0);

	gl::glClear(gl::COLOR_BUFFER_BIT | gl::DEPTH_BUFFER_BIT);
}

fn void Renderer.draw(&self, GameObject* object, Camera* camera)
{

	if(!object.active)
	{
		return;
	}

	MeshRenderer* mesh_renderer = &object.renderer;

	if(mesh_renderer.mesh == null)
	{
		return;
	}

	if(mesh_renderer.material == null)
	{
		return;
	}

	Material* material = mesh_renderer.material;
	if(material.shader == null)
	{
		return;
	}

	material.bind();
	
	Shader* shader = material.shader;

	//
	// MATRICES
	//
	Mat4 model = object.transform.matrix();

	shader.set_mat4("model", &model.data[0]);
	shader.set_mat4("view", &camera.view.data[0]);
	shader.set_mat4("projection", &camera.projection.data[0]);
	shader.set_vec3("lightPosition", 0, 5, 0);
	shader.set_vec3("lightColour", 1, 1, 1);


	// Camera position for specular lighting
	shader.set_vec3(
		"viewPosition",
		camera.position.x,
		camera.position.y,
		camera.position.z
	);


// Material shininess
	shader.set_float(
		"shininess",
		32.0
	);

	//
	// DRAW
	//
	gl::glBindVertexArray(mesh_renderer.mesh.vao);
	gl::glDrawElements(gl::TRIANGLES, mesh_renderer.mesh.index_count, gl::UNSIGNED_INT, null);
	gl::glBindVertexArray(0);

	self.draw_calls += 1;
	self.triangles += mesh_renderer.mesh.index_count / 3;
}

fn void Renderer.end(&self)
{

}
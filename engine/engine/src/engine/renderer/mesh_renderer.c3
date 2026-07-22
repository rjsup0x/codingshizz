module engine::renderer::mesh_renderer;

import engine::graphics::mesh;

import engine::renderer::material;

struct MeshRenderer
{
	Mesh* mesh;
	Material* material;
}
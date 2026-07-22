module engine::core::game_object;

import engine::core::transform;

import engine::renderer::mesh_renderer;

struct GameObject
{
	Transform transform;
	MeshRenderer renderer;
	bool active;
}

fn GameObject game_object_create()
{
	return {
		.transform = transform::transform_create(),
		.renderer = {},
		.active = true
	};
}

fn void GameObject.update(&self,float delta)
{
	self.transform.update();
}
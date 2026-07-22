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

// ensure objects are higher than the floor | swap with collisions later
fn void GameObject.keep_above_floor(&self)
{
	if(self.transform.position.y < 1.0)
	{
		self.transform.position.y = 1.0;
	}
}
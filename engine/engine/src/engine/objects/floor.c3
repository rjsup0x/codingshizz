module engine::objects::floor;

import engine::core::game_object;
import engine::assets::asset_manager;
import engine::core::vec3;

struct Floor
{
	GameObject object;
}

fn Floor floor_create()
{
	Floor floor;

	floor.object = game_object::game_object_create();

	floor.object.transform.position =
		vec3::vec3_init(0,0,0);

	return floor;
}

fn void Floor.load_assets(&self, AssetManager* assets)
{
	self.object.renderer.mesh = assets.get_mesh(1);

	self.object.renderer.material = assets.get_material(2);
}
module engine::objects::player;

import engine::core::game_object;
import engine::core::vec3;

import engine::assets::asset_manager;

struct Player
{
	GameObject object;
	float speed;
	int health;
}

fn Player player_create()
{
	return {
		.object = game_object::game_object_create(),
		.speed = 5.0,
		.health = 100
	};
}

fn void Player.load_assets(&self, AssetManager* assets)
{

	self.object.renderer.mesh = assets.get_mesh(0);

	self.object.renderer.material = assets.get_material(0);

}

fn void Player.update(&self, float delta)
{
	// Vec3 movement = vec3::vec3_init(0, 0, self.speed * delta);

	// self.object.transform.position = self.object.transform.position.add(movement);
}
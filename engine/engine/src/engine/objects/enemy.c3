module engine::objects::enemy;

import engine::core::game_object;
import engine::core::vec3;

import engine::assets::asset_manager;

struct Enemy
{
	GameObject object;
	float speed;
	int health;
	float detection_range;
}

fn Enemy enemy_create()
{
	return {
		.object = game_object::game_object_create(),
		.speed = 2.0,
		.health = 50,
		.detection_range = 10.0
	};
}

fn void Enemy.load_assets(&self, AssetManager* assets)
{
	self.object.renderer.mesh = assets.get_mesh(0);
	self.object.renderer.material = assets.get_material(0);
}

fn void Enemy.update(&self, float delta)
{
	self.object.transform.rotation.y += self.speed * delta;
	self.object.transform.rotation.x += self.speed * delta;
}
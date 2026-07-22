module engine::objects::player;

import sdl;

import engine::core::game_object;
import engine::core::vec3;

import engine::assets::asset_manager;

import engine::platform::input;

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

fn void Player.update(&self, Input* input, float delta)
{
	Vec3 movement = vec3::vec3_init(0,0,0);

	// if player moves wasd
	if(input.keys[(int)sdl::Scancode.W])
	{
		movement.z -= self.speed * delta;
	}

	if(input.keys[(int)sdl::Scancode.S])
	{
		movement.z += self.speed * delta;
	}

	if(input.keys[(int)sdl::Scancode.A])
	{
		movement.x -= self.speed * delta;
	}

	if(input.keys[(int)sdl::Scancode.D])
	{
		movement.x += self.speed * delta;
	}
	

	self.object.transform.position =
		self.object.transform.position.add(movement);

	// float sensitivity = 0.002;


	// self.object.transform.rotation.y +=
	// 	input.mouse_delta_x * sensitivity;


	// self.object.transform.rotation.x +=
	// 	input.mouse_delta_y * sensitivity;

	// if(self.object.transform.rotation.x > 1.5)
	// {
	// 	self.object.transform.rotation.x = 1.5;
	// }

	// if(self.object.transform.rotation.x < -1.5)
	// {
	// 	self.object.transform.rotation.x = -1.5;
	// }
}
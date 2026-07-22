module engine::scene::scene;

import std::collections::list;

import engine::objects::player;
import engine::objects::enemy;
import engine::renderer::camera;
import engine::renderer::renderer;
import engine::assets::asset_manager;
import engine::core::vec3;

struct Scene
{
	Player player;
	List{Enemy} enemies;
	Camera camera;
}

fn Scene scene_create()
{
	Scene scene;

	scene.player = player::player_create();
	scene.enemies.init(mem);
	scene.camera = camera::create_camera();

	return scene;
}

fn void Scene.destroy(&self)
{
	self.enemies.free();
}

fn void Scene.load_assets(&self, AssetManager* assets)
{
	self.player.load_assets(assets);

	foreach (usz i, &enemy : self.enemies)
	{
		enemy.load_assets(assets);
	}
}

fn void Scene.spawn_enemy(&self, Vec3 position)
{
	Enemy enemy = enemy::enemy_create();

	enemy.object.transform.position = position;

	self.enemies.push(enemy);
}

fn void Scene.update(&self, float delta)
{
	self.player.update(delta);

	foreach (usz i, &enemy : self.enemies) {
		enemy.update(delta);
	}
}

fn void Scene.render(&self, Renderer* renderer)
{
	renderer.draw(&self.player.object, &self.camera);

	foreach (usz i, &enemy : self.enemies) {
		renderer.draw(&enemy.object, &self.camera);
	}
}
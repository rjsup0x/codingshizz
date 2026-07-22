module engine::scene::scene;

import std::collections::list;

import engine::objects::player;
import engine::objects::enemy;
import engine::renderer::camera;
import engine::renderer::renderer;
import engine::assets::asset_manager;
import engine::core::vec3;
import engine::platform::input;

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
    // Player uses wall.jpg
    self.player.load_assets(assets);
	// mesh 0 is just a default cube
    self.player.object.renderer.mesh = assets.get_mesh(0);
	// material 1 is wall.jpg
    self.player.object.renderer.material = assets.get_material(1);

    // Enemies use debug texture
    foreach (usz i, &enemy : self.enemies)
    {
        enemy.load_assets(assets);
		// mesh 0 is just a default cube
        enemy.object.renderer.mesh = assets.get_mesh(0);
		// material 0 is just default from pixels in main
        enemy.object.renderer.material = assets.get_material(0);
    }
}

fn void Scene.spawn_enemy(&self, Vec3 position)
{
	Enemy enemy = enemy::enemy_create();

	enemy.object.transform.position = position;

	self.enemies.push(enemy);
}

fn void Scene.update(
	&self,
	Input* input,
	float delta
)
{
	self.player.update(
		input,
		delta
	);

	self.camera.target = self.player.object.transform.position;

	self.camera.rotation = self.player.object.transform.rotation;

	self.camera.update();


	foreach (usz i, &enemy : self.enemies)
	{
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
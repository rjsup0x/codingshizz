module engine::scene::scene;

import std::collections::list;

import engine::objects::player;
import engine::objects::enemy;
import engine::renderer::camera;
import engine::renderer::renderer;
import engine::assets::asset_manager;
import engine::core::vec3;
import engine::platform::input;
import engine::objects::floor;

struct Scene
{
	Player player;
	Floor floor;
	List{Enemy} enemies;
	Camera camera;
}

fn Scene scene_create()
{
	Scene scene;

	scene.player = player::player_create();
	scene.floor = floor::floor_create();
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
	// load the floor assets
	self.floor.load_assets(assets);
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

fn void Scene.update(&self, Input* input, float delta)
{
    self.player.update(input, delta);

    self.player.object.keep_above_floor();


    // Mouse controls camera
    self.camera.rotation.y +=
        input.mouse_delta_x * 0.002;

    self.camera.rotation.x +=
        input.mouse_delta_y * 0.002;


    // Clamp looking up/down
    self.camera.rotation.x =
        vec3::clamp(
            self.camera.rotation.x,
            -89,
            89
        );


    // Camera follows player
    self.camera.target =
        self.player.object.transform.position;


    self.camera.update();


    foreach (usz i, &enemy : self.enemies)
    {
        enemy.update(delta);
        enemy.object.keep_above_floor();
    }
}

fn void Scene.render(&self, Renderer* renderer)
{
	renderer.draw(&self.floor.object, &self.camera);
	renderer.draw(&self.player.object, &self.camera);

	foreach (usz i, &enemy : self.enemies) {
		renderer.draw(&enemy.object, &self.camera);
	}
}
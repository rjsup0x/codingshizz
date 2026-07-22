module engine;

import engine::platform::window;
import engine::platform::input;
import engine::platform::time;

import engine::renderer::renderer;
import engine::renderer::shader;
import engine::renderer::material;

import engine::assets::asset_manager;
import engine::assets::shader_loader;

import engine::scene::scene;

import engine::graphics::mesh;
import engine::graphics::texture;

import engine::core::vec3;

const int SCREEN_WIDTH = 1280;
const int SCREEN_HEIGHT = 720;

fn int main(String[] args)
{
	Window window = window::window_create("MiniEngine", SCREEN_WIDTH, SCREEN_HEIGHT);

	Input input = input::input_create();

	Time time = time::time_create();

	Renderer renderer = renderer::renderer_create();

	AssetManager assets = asset_manager::asset_manager_create();
	defer assets.destroy();

	//
	// SHADER
	//
	Shader shader = shader_loader::load_shader(
		"Z:/codingshizz/engine/engine/src/engine/assets/shaders/basic.vert",
		"Z:/codingshizz/engine/engine/src/engine/assets/shaders/basic.frag"
	);
	assets.add_shader(shader);

	
	// MATERIAL
	
	// char[] pixels =
	// {
	// 	255,0,0,255,
	// 	0,255,0,255,
	// 	0,0,255,255,
	// 	255,255,0,255
	// };

	// Texture texture_test = texture::texture_create(2, 2, &pixels[0]);
	// assets.add_texture(texture_test);

	//enemy texture
	Texture enemy_texture = texture_loader::load_texture(
		"Z:/codingshizz/engine/engine/src/engine/assets/textures/CaveMagma.png"
	);

	assets.add_texture(enemy_texture);

	// player texture
	Texture texture = texture_loader::load_texture(
        "Z:/codingshizz/engine/engine/src/engine/assets/textures/CaveBush.png"
    );

	assets.add_texture(texture);

	// enemy mats

	Material enemy_material = material::material_create(
		assets.get_shader(0),
		assets.get_texture(0),
		vec3::vec3_init(1,1,1),
		0.0,
		0.5
	);

	assets.add_material(enemy_material);

	// player mats
	Material player_material = material::material_create(
		assets.get_shader(0),
		assets.get_texture(1),
		vec3::vec3_init(1,1,1),
		0.0,
		0.5
	);

	assets.add_material(player_material);

	//
	// MESH
	//
	float[] vertices =
	{
		// front (+z)
		-0.5,-0.5, 0.5, 0,0,
		0.5,-0.5, 0.5, 1,0,
		0.5, 0.5, 0.5, 1,1,
		-0.5, 0.5, 0.5, 0,1,

		// back (-z)
		-0.5,-0.5,-0.5, 0,0,
		0.5,-0.5,-0.5, 1,0,
		0.5, 0.5,-0.5, 1,1,
		-0.5, 0.5,-0.5, 0,1,

		// left (-x)
		-0.5,-0.5,-0.5, 0,0,
		-0.5,-0.5, 0.5, 1,0,
		-0.5, 0.5, 0.5, 1,1,
		-0.5, 0.5,-0.5, 0,1,

		// right (+x)
		0.5,-0.5, 0.5, 0,0,
		0.5,-0.5,-0.5, 1,0,
		0.5, 0.5,-0.5, 1,1,
		0.5, 0.5, 0.5, 0,1,

		// top (+y)
		-0.5, 0.5, 0.5, 0,0,
		0.5, 0.5, 0.5, 1,0,
		0.5, 0.5,-0.5, 1,1,
		-0.5, 0.5,-0.5, 0,1,

		// bottom (-y)
		-0.5,-0.5,-0.5, 0,0,
		0.5,-0.5,-0.5, 1,0,
		0.5,-0.5, 0.5, 1,1,
		-0.5,-0.5, 0.5, 0,1
	};

	uint[] indices =
	{
		0,1,2, 2,3,0,       // front
		4,5,6, 6,7,4,       // back
		8,9,10, 10,11,8,    // left
		12,13,14, 14,15,12, // right
		16,17,18, 18,19,16, // top
		20,21,22, 22,23,20  // bottom
	};

	Mesh mesh = mesh::mesh_create(vertices, indices);
	assets.add_mesh(mesh);

	//
	// WORLD
	//
	Scene scene = scene::scene_create();

	//
	// CREATE OBJECTS FIRST
	//
	scene.spawn_enemy(vec3::vec3_init(-3, 0, -5));
	scene.spawn_enemy((vec3::vec3_init(0, 0, -5)));
	scene.player.object.transform.position = vec3::vec3_init(0,0,0);

	//
	// LOAD ASSETS AFTER OBJECT CREATION
	//
	scene.load_assets(&assets);

	while(!input.quit)
	{
		time.update();

		input.update();

		scene.update(
			&input,
			time.delta
		);

		renderer.begin();

		scene.render(&renderer);

		renderer.end();

		window.swap_buffers();
	}

	window.destroy();

	return 0;
}
module engine::renderer::camera;

import engine::core::mat4;
import engine::core::vec3;

struct Camera
{
	Vec3 position;
	Mat4 view;
	Mat4 projection;
}

fn Camera create_camera()
{
	Camera camera =
	{
		.position = vec3::vec3_init(0, 0, 0 ),

		.projection = mat4::mat4_perspective(1.0, 1280.0 / 720.0, 0.1, 100.0)
	};

	camera.update();

	return camera;
}

fn void Camera.update(&self)
{
    self.view = mat4::mat4_look_at(self.position, vec3::vec3_init(0,0,-5), vec3::vec3_init(0,1,0));
}
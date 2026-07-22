module engine::renderer::camera;

import engine::core::mat4;
import engine::core::vec3;

struct Camera
{
	Vec3 position;
	Vec3 target;

	Vec3 rotation;

	float distance;
	float height;

	Mat4 view;
	Mat4 projection;
}

fn Camera create_camera()
{
	Camera camera =
	{
		.position = vec3::vec3_init(0,0,0),
		.rotation = vec3::vec3_init(0,0,0),

		.distance = 5.0,
		.height = 2.0,

		.projection = mat4::mat4_perspective(
			1.0,
			1280.0 / 720.0,
			0.1,
			100.0
		)
	};

	camera.update();

	return camera;
}

fn void Camera.update(&self)
{
	float pitch = self.rotation.x;
	float yaw = self.rotation.y;


	Vec3 forward = vec3::vec3_init(
		vec3::sin(yaw) * vec3::cos(pitch),
		vec3::sin(pitch),
		-vec3::cos(yaw) * vec3::cos(pitch)
	);


	forward = forward.normalize();


	self.position =
		self.target
		.sub(forward.scale(self.distance))
		.add(vec3::vec3_init(0,self.height,0));


	self.view = mat4::mat4_look_at(
		self.position,
		self.target.add(vec3::vec3_init(0,1,0)),
		vec3::vec3_init(0,1,0)
	);
}
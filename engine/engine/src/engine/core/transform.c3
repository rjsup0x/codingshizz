module engine::core::transform;

import engine::core::vec3;
import engine::core::mat4;

struct Transform
{
	Vec3 position;
	Vec3 rotation;
	Vec3 scale;
}

fn Transform transform_create()
{
	return {
		.position = vec3::vec3_init(0,0,0),
		.rotation = vec3::vec3_init(0,0,0),
		.scale = vec3::vec3_init(1,1,1)
	};
}

fn Mat4 Transform.matrix(&self)
{
	// translates objects in x, y, or z directions
	Mat4 translation = mat4::mat4_translate(
		self.position.x,
		self.position.y,
		self.position.z
	);

	// for x and y rotate them using mat4_rotate
	Mat4 rotation_x = mat4::mat4_rotate_y(self.rotation.x);
	Mat4 rotation_y = mat4::mat4_rotate_x(self.rotation.y);

	// multiply the rotation directions 
	Mat4 rotation = mat4::mat4_multiply(rotation_x, rotation_y);

	// translate the x, y, z to abide by rotation
	return mat4::mat4_multiply(translation, rotation);
}

fn void Transform.update(&self)
{
	// reserved for future rotation/scale updates
}
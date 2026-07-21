module engine::core::transform;

import engine::core::vec3;

struct transform
{
	Vec3 position;
	Vec3 rotation;
	vec3 scale;
}

fn Transform Transform.create()
{
	return {
		position = Vec3.init(
			0, 0, 0
		),

		rotation = Vec3.init(
			0, 0, 0
		),

		scale = Vec3.init(
			1, 1, 1
		)
	};
}
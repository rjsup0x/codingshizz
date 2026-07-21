module engine::core::vec3;

struct vec3 
{
	float x;
	float y;
	float z;
}

fn Vec3 Vec3.init(float x, float y, float z)
{
	return { 
		x = x, 
		y = y, 
		z = z 
	};
}

fn Vec3 Vec3.add(Vec3 a, Vec3 b)
{
	return {
		x = a.x + b.x,
		y = a.y + b.y,
		z = a.z + b.z
	};
}

fn Vec3 Vec3.scale(Vec3 value, float amount)
{
	return {
		x = value.x * amount;
		y = value.y * amount;
		z = value.z * amount;
	};
}
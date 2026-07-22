module engine::core::vec3;

import std::math;

struct Vec3 
{
	float x;
	float y;
	float z;
}


fn Vec3 vec3_init(float x, float y, float z)
{
	return 
	{
		.x = x,
		.y = y,
		.z = z
	};
}


fn Vec3 Vec3.add(self, Vec3 b)
{
	return 
	{
		.x = self.x + b.x,
		.y = self.y + b.y,
		.z = self.z + b.z
	};
}


fn Vec3 Vec3.sub(self, Vec3 b)
{
	return
	{
		.x = self.x - b.x,
		.y = self.y - b.y,
		.z = self.z - b.z
	};
}


fn Vec3 Vec3.scale(self, float amount)
{
	return
	{
		.x = self.x * amount,
		.y = self.y * amount,
		.z = self.z * amount
	};
}


fn float Vec3.dot(self, Vec3 b)
{
	return
		self.x*b.x +
		self.y*b.y +
		self.z*b.z;
}


fn Vec3 Vec3.cross(self, Vec3 b)
{
	return
	{
		.x = self.y*b.z - self.z*b.y,
		.y = self.z*b.x - self.x*b.z,
		.z = self.x*b.y - self.y*b.x
	};
}


fn Vec3 Vec3.normalize(self)
{
	float length =
		math::sqrt(
			self.x*self.x +
			self.y*self.y +
			self.z*self.z
		);


	return
	{
		.x = self.x / length,
		.y = self.y / length,
		.z = self.z / length
	};
}

fn Vec3 vec3_sub(Vec3 a, Vec3 b)
{
    return vec3_init(
        a.x - b.x,
        a.y - b.y,
        a.z - b.z
    );
}


fn float vec3_dot(Vec3 a, Vec3 b)
{
    return
        a.x * b.x +
        a.y * b.y +
        a.z * b.z;
}


fn Vec3 vec3_cross(Vec3 a, Vec3 b)
{
    return vec3_init(
        a.y * b.z - a.z * b.y,
        a.z * b.x - a.x * b.z,
        a.x * b.y - a.y * b.x
    );
}


fn Vec3 vec3_normalize(Vec3 v)
{
    float length =
        math::sqrt(
            v.x * v.x +
            v.y * v.y +
            v.z * v.z
        );


    return vec3_init(
        v.x / length,
        v.y / length,
        v.z / length
    );
}

fn float sin(float value)
{
	return (float)math::sin(value);
}


fn float cos(float value)
{
	return (float)math::cos(value);
}

fn float clamp(float value, float min, float max)
{
	if(value < min)
	{
		return min;
	}

	if(value > max)
	{
		return max;
	}

	return value;
}
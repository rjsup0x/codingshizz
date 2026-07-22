module engine::core::mat4;

import std::math;
import engine::core::vec3;

struct Mat4
{
	float[16] data;
}

fn Mat4 mat4_identity()
{
	return {
		.data = {
			1,0,0,0,
			0,1,0,0,
			0,0,1,0,
			0,0,0,1
		}
	};
}

fn Mat4 mat4_translate(float x, float y, float z)
{
	return {
		.data = {
			1,0,0,0,
			0,1,0,0,
			0,0,1,0,
			x,y,z,1
		}
	};
}

fn Mat4 mat4_perspective(float fov, float aspect, float near, float far)
{
	float f = (float)(1.0 / math::tan(fov * 0.5));

	return {
		.data = {
			f/aspect,0,0,0,
			0,f,0,0,
			0,0,(far+near)/(near-far),-1,
			0,0,(2*far*near)/(near-far),0
		}
	};
}

fn Mat4 mat4_look_at(engine::core::vec3::Vec3 eye, engine::core::vec3::Vec3 target, engine::core::vec3::Vec3 up)
{
    engine::core::vec3::Vec3 forward = vec3::vec3_normalize(
		vec3::vec3_sub(target, eye)
    );

    engine::core::vec3::Vec3 right = vec3::vec3_normalize(
        vec3::vec3_cross(
            forward,
            up
        )
    );

    engine::core::vec3::Vec3 new_up = vec3::vec3_cross(right, forward);

    return {
        .data = {
             right.x,
             new_up.x,
            -forward.x,
             0,

             right.y,
             new_up.y,
            -forward.y,
             0,

             right.z,
             new_up.z,
            -forward.z,
             0,

            -vec3::vec3_dot(right, eye),
            -vec3::vec3_dot(new_up, eye),
             vec3::vec3_dot(forward, eye),
             1
        }
    };
}

fn Mat4 mat4_rotate_y(float angle)
{
	float c = (float)math::cos(angle);
	float s = (float)math::sin(angle);

	return {
		.data = {
			c, 0, -s, 0,
			0, 1,  0, 0,
			s, 0,  c, 0,
			0, 0,  0, 1
		}
	};
}

fn Mat4 mat4_rotate_x(float angle)
{
    float c = (float)math::cos(angle);
    float s = (float)math::sin(angle);

    return {
        .data = {
            1, 0,  0, 0,
            0, c, -s, 0,
            0, s,  c, 0,
            0, 0,  0, 1
        }
    };
}


fn Mat4 mat4_multiply(Mat4 a, Mat4 b)
{
	Mat4 result;

	for (int col = 0; col < 4; col++)
	{
		for (int row = 0; row < 4; row++)
		{
			float sum = 0;
			for (int k = 0; k < 4; k++) {
				sum += a.data[k*4 + row] * b.data[col*4 + k];
			}
			result.data[col*4 + row] = sum;
		}
	}

	return result;
}
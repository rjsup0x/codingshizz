module engine::renderer::material;

import std::io;

import engine::renderer::shader;

import engine::graphics::texture;
import engine::graphics::gl;

import engine::core::vec3;

struct Material
{
	Shader* shader;
	Texture* texture;
	Vec3 colour;
	float metalic;
	float roughness;
}

fn Material material_create(Shader* shader, Texture* texture, Vec3 colour, float metalic, float roughness)
{
	return {
		.shader = shader,
		.texture = texture,
		.colour = colour,
		.metalic = metalic,
		.roughness = roughness
	};
}

fn void Material.bind(&self)
{
	// io::printf(
	// 	"Binding material shader %d texture %d\n",
	// 	self.shader.id,
	// 	self.texture.id
	// );

    if (self.shader != null)
    {
        self.shader.use();

        self.shader.set_vec3(
            "materialColour",
            self.colour.x,
            self.colour.y,
            self.colour.z
        );
    }

    if(self.texture != null)
    {
        gl::glActiveTexture(gl::TEXTURE0);
        gl::glBindTexture(
            gl::TEXTURE_2D,
            self.texture.id
        );

        self.shader.set_int(
            "mainTexture",
            0
        );
    }
}
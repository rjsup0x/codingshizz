module engine::graphics::texture;

import engine::graphics::gl;

struct Texture
{
	uint id;
	int width;
	int height;
}

fn Texture texture_create(
    int width,
    int height,
    char* pixels)
{
    Texture texture;

    texture.width = width;
    texture.height = height;

    gl::glGenTextures(1, &texture.id);

    gl::glBindTexture(gl::TEXTURE_2D, texture.id);

    gl::glTexParameteri(
        gl::TEXTURE_2D,
        gl::TEXTURE_WRAP_S,
        gl::REPEAT
    );

    gl::glTexParameteri(
        gl::TEXTURE_2D,
        gl::TEXTURE_WRAP_S,
        gl::REPEAT
    );

    gl::glTexParameteri(
        gl::TEXTURE_2D,
        gl::TEXTURE_MIN_FILTER,
        gl::LINEAR_MIPMAP_LINEAR
    );

    gl::glTexParameteri(
        gl::TEXTURE_2D,
        gl::TEXTURE_MAG_FILTER,
        gl::LINEAR
    );

    gl::glTexImage2D(
        gl::TEXTURE_2D,
        0,
        gl::RGBA,
        width,
        height,
        0,
        gl::RGBA,
        gl::UNSIGNED_BYTE,
        pixels
    );

    gl::glGenerateMipmap(gl::TEXTURE_2D);

    return texture;
}

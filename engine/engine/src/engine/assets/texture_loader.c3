module engine::assets::texture_loader;

import engine::graphics::texture;
import engine::assets::stb_image;

import std::io;


fn Texture load_texture(String filename)
{
    int width;
    int height;
    int channels;


    char* pixels =
        stb_image::stbi_load(
            filename,
            &width,
            &height,
            &channels,
            4
        );


    if (pixels == null)
    {
        io::printn("Texture failed to load");
    }


    Texture texture =
        texture::texture_create(
            width,
            height,
            pixels
        );


    stb_image::stbi_image_free(pixels);


    return texture;
}

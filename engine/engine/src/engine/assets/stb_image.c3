module engine::assets::stb_image;

extern fn char* stbi_load(
    char* filename,
    int* x,
    int* y,
    int* channels_in_file,
    int desired_channels
);

extern fn void stbi_image_free(void* ptr);

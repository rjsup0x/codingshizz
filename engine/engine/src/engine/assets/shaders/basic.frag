#version 330 core

out vec4 FragColor;

in vec2 TexCoord;

uniform sampler2D mainTexture;
uniform vec3 materialColour;


void main()
{
    vec4 tex =
        texture(
            mainTexture,
            TexCoord
        );


    FragColor =
        tex *
        vec4(materialColour,1.0);
}
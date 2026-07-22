#version 330 core

out vec4 FragColor;


in vec2 TexCoord;
in vec3 Normal;
in vec3 FragPos;


uniform sampler2D mainTexture;
uniform vec3 materialColour;


uniform vec3 lightPosition;
uniform vec3 lightColour;


void main()
{
    vec4 tex =
        texture(mainTexture, TexCoord);


    vec3 norm =
        normalize(Normal);


    vec3 lightDir =
        normalize(lightPosition - FragPos);


    float diffuse =
        max(dot(norm, lightDir),0.0);


    vec3 lighting =
        vec3(0.2) +
        diffuse * lightColour;


    FragColor =
        tex *
        vec4(lighting,1.0);
}
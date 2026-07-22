#version 330 core

out vec4 FragColor;

in vec2 TexCoord;
in vec3 Normal;
in vec3 FragPos;


uniform sampler2D mainTexture;


// Light
uniform vec3 lightPosition;
uniform vec3 lightColour;


// Camera
uniform vec3 viewPosition;


// Material
uniform float shininess;



void main()
{
    vec4 tex = texture(mainTexture, TexCoord);


    // Normalise vectors
    vec3 norm = normalize(Normal);


    // Direction from fragment to light
    vec3 lightDir =
        normalize(lightPosition - FragPos);



    // -------------------------
    // Ambient
    // -------------------------

    float ambientStrength = 0.15;

    vec3 ambient =
        ambientStrength * lightColour;



    // -------------------------
    // Diffuse
    // -------------------------

    float diffuseStrength =
        max(dot(norm, lightDir), 0.0);


    vec3 diffuse =
        diffuseStrength * lightColour;



    // -------------------------
    // Specular (Blinn-Phong)
    // -------------------------

    vec3 viewDir =
        normalize(viewPosition - FragPos);


    vec3 halfwayDir =
        normalize(lightDir + viewDir);


    float spec =
        pow(
            max(dot(norm, halfwayDir), 0.0),
            shininess
        );


    vec3 specular =
        spec * lightColour;



    // -------------------------
    // Attenuation
    // -------------------------

    float distance =
        length(lightPosition - FragPos);


    float attenuation =
        1.0 /
        (
            1.0 +
            0.09 * distance +
            0.032 * distance * distance
        );



    ambient *= attenuation;
    diffuse *= attenuation;
    specular *= attenuation;



    vec3 lighting =
        ambient +
        diffuse +
        specular;



    FragColor =
        tex *
        vec4(lighting, 1.0);
}
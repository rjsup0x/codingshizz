module engine::graphics::gl;

// Vertex arrays

alias GlGenVertexArraysFn = fn void(GLsizei count, GLuint* arrays);
alias GlBindVertexArrayFn = fn void(GLuint array);

GlGenVertexArraysFn glGenVertexArrays;
GlBindVertexArrayFn glBindVertexArray;


// Buffers

alias GlGenBuffersFn = fn void(GLsizei count, GLuint* buffers);
alias GlBindBufferFn = fn void(GLenum target, GLuint buffer);
alias GlBufferDataFn = fn void(GLenum target, long size, void* data, GLenum usage);

GlGenBuffersFn glGenBuffers;
GlBindBufferFn glBindBuffer;
GlBufferDataFn glBufferData;


alias GlPixelStoreiFn =
    fn void(
        uint pname,
        int param
    );


GlPixelStoreiFn glPixelStorei;

// Attributes

alias GlVertexAttribPointerFn =
    fn void(
        GLuint index,
        int size,
        GLenum type,
        bool normalized,
        int stride,
        void* pointer
    );

alias GlEnableVertexAttribArrayFn =
    fn void(GLuint index);


GlVertexAttribPointerFn glVertexAttribPointer;
GlEnableVertexAttribArrayFn glEnableVertexAttribArray;


// Drawing

alias GlDrawElementsFn =
    fn void(
        GLenum mode,
        int count,
        GLenum type,
        void* indices
    );

GlDrawElementsFn glDrawElements;


// Shaders

alias GlCreateShaderFn =
    fn GLuint(GLenum type);

alias GlShaderSourceFn =
    fn void(
        GLuint shader,
        int count,
        char** source,
        int* length
    );

alias GlCompileShaderFn =
    fn void(GLuint shader);


GlCreateShaderFn glCreateShader;
GlShaderSourceFn glShaderSource;
GlCompileShaderFn glCompileShader;


alias GlCreateProgramFn =
    fn GLuint();

alias GlAttachShaderFn =
    fn void(
        GLuint program,
        GLuint shader
    );

alias GlLinkProgramFn =
    fn void(GLuint program);

alias GlDeleteShaderFn =
    fn void(GLuint shader);

alias GlUseProgramFn =
    fn void(GLuint program);


GlCreateProgramFn glCreateProgram;
GlAttachShaderFn glAttachShader;
GlLinkProgramFn glLinkProgram;
GlDeleteShaderFn glDeleteShader;
GlUseProgramFn glUseProgram;

alias GlGetShaderivFn =
    fn void(
        GLuint shader,
        GLenum pname,
        int* params
    );

alias GlGetShaderInfoLogFn =
    fn void(
        GLuint shader,
        int maxLength,
        int* length,
        char* infoLog
    );

alias GlGetProgramivFn =
    fn void(
        GLuint program,
        GLenum pname,
        int* params
    );

alias GlGetProgramInfoLogFn =
    fn void(
        GLuint program,
        int maxLength,
        int* length,
        char* infoLog
    );

GlGetShaderivFn glGetShaderiv;
GlGetShaderInfoLogFn glGetShaderInfoLog;
GlGetProgramivFn glGetProgramiv;
GlGetProgramInfoLogFn glGetProgramInfoLog;

// Uniforms

alias GlGetUniformLocationFn =
    fn GLint(
        GLuint program,
        char* name
    );


alias GlUniformMatrix4fvFn =
    fn void(
        GLint location,
        int count,
        bool transpose,
        float* value
    );


alias GlUniform3fFn =
    fn void(
        GLint location,
        float x,
        float y,
        float z
    );


alias GlUniform1iFn =
    fn void(
        GLint location,
        int value
    );

alias GlUniform1fFn =
    fn void(
        GLint location,
        float value
    );

GlUniform1fFn glUniform1f;


GlGetUniformLocationFn glGetUniformLocation;

GlUniformMatrix4fvFn glUniformMatrix4fv;

GlUniform3fFn glUniform3f;

GlUniform1iFn glUniform1i;


// Textures

// Textures

alias GlGenTexturesFn =
    fn void(
        int count,
        GLuint* textures
    );


alias GlBindTextureFn =
    fn void(
        GLenum target,
        GLuint texture
    );


alias GlTexImage2DFn =
    fn void(
        GLenum target,
        int level,
        int internalformat,
        int width,
        int height,
        int border,
        GLenum format,
        GLenum type,
        void* data
    );


alias GlTexParameteriFn =
    fn void(
        GLenum target,
        GLenum pname,
        int param
    );


alias GlActiveTextureFn =
    fn void(
        GLenum texture
    );

// ADDED: glGenerateMipmap function pointer
alias GlGenerateMipmapFn =
    fn void(
        GLenum target
    );


GlGenTexturesFn glGenTextures;
GlBindTextureFn glBindTexture;

GlTexImage2DFn glTexImage2D;
GlTexParameteriFn glTexParameteri;
GlActiveTextureFn glActiveTexture;

// ADDED: glGenerateMipmap variable
GlGenerateMipmapFn glGenerateMipmap;


// State

alias GlEnableFn =
    fn void(GLenum capability);

alias GlClearColorFn =
    fn void(
        float r,
        float g,
        float b,
        float a
    );

alias GlClearFn =
    fn void(GLbitfield mask);


GlEnableFn glEnable;
GlClearColorFn glClearColor;
GlClearFn glClear;

// OpenGL basic types

alias GLenum = uint;
alias GLuint = uint;
alias GLint = int;
alias GLsizei = int;
alias GLboolean = bool;
alias GLbitfield = uint;


// Buffers

const GLenum ARRAY_BUFFER = 0x8892;
const GLenum ELEMENT_ARRAY_BUFFER = 0x8893;
const GLenum STATIC_DRAW = 0x88E4;


// Drawing

const GLenum TRIANGLES = 0x0004;
const GLenum UNSIGNED_INT = 0x1405;


// Vertex attributes

const GLenum FLOAT = 0x1406;


// Clear

const GLbitfield COLOR_BUFFER_BIT = 0x00004000;
const GLbitfield DEPTH_BUFFER_BIT = 0x00000100;


// Depth

const GLenum DEPTH_TEST = 0x0B71;


// Shader types

const GLenum VERTEX_SHADER = 0x8B31;
const GLenum FRAGMENT_SHADER = 0x8B30;

const uint TEXTURE_2D = 0x0DE1;


const uint RGBA = 0x1908;


const uint UNSIGNED_BYTE = 0x1401;


const uint TEXTURE_MIN_FILTER = 0x2801;


const uint TEXTURE_MAG_FILTER = 0x2800;


const uint LINEAR = 0x2601;


const uint TEXTURE0 = 0x84C0;

const uint UNPACK_ALIGNMENT = 0x0CF5;
const uint TEXTURE_WRAP_S = 0x2802;
const uint REPEAT = 0x2901;
const uint LINEAR_MIPMAP_LINEAR = 0x2703;
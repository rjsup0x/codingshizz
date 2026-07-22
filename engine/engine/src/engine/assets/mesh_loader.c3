module engine::assets::mesh_loader;

import engine::graphics::mesh;
import engine::core::vec3;

import std::collections::list;
import std::io::file;


// Loads triangulated OBJ files with:
// v  = position
// vt = texture coordinate
// vn = normal
// f  = face
//
// Output vertex layout:
// x y z u v nx ny nz

fn Mesh load_mesh(String filename)
{
    @pool()
    {
        // ----------------------------------------
        // LOAD FILE (same as your JSON loader)
        // ----------------------------------------

        char[] file_data = file::load_temp(filename)!!;
        String text = (String)file_data;


        // ----------------------------------------
        // TEMP OBJ DATA
        // ----------------------------------------

        List{Vec3} positions;
        List{float} texcoords;
        List{Vec3} normals;

        positions.init(mem);
        texcoords.init(mem);
        normals.init(mem);


        // ----------------------------------------
        // FINAL MESH DATA
        // ----------------------------------------

        List{float} vertices;
        List{uint} indices;

        vertices.init(mem);
        indices.init(mem);


        // ----------------------------------------
        // PARSE OBJ
        // ----------------------------------------

        foreach(String raw_line : text.split(mem, "\n"))
        {
            // Strip trailing '\r' (Windows line endings) and any
            // surrounding whitespace so token indices don't shift.
            String line = raw_line.trim();

            if(line.len == 0)
            {
                continue;
            }

            // Skip comments
            if(line[0] == '#')
            {
                continue;
            }

            String[] raw_parts = line.split(mem, " ");

            // Filter out empty tokens caused by repeated/multiple spaces
            List{String} part_list;
            part_list.init(mem);
            foreach(String p : raw_parts)
            {
                if(p.len > 0)
                {
                    part_list.push(p);
                }
            }
            String[] parts = part_list.array_view();

            if(parts.len == 0)
            {
                continue;
            }


            // POSITION
            // v x y z
            if(parts[0] == "v")
            {
                positions.push(
                    vec3::vec3_init(
                        parts[1].to_float()!!,
                        parts[2].to_float()!!,
                        parts[3].to_float()!!
                    )
                );
            }


            // UV
            // vt u v
            else if(parts[0] == "vt")
            {
                texcoords.push(parts[1].to_float()!!);
                texcoords.push(parts[2].to_float()!!);
            }


            // NORMAL
            // vn x y z
            else if(parts[0] == "vn")
            {
                normals.push(
                    vec3::vec3_init(
                        parts[1].to_float()!!,
                        parts[2].to_float()!!,
                        parts[3].to_float()!!
                    )
                );
            }


            // FACE
            // f v/vt/vn v/vt/vn v/vt/vn
            else if(parts[0] == "f")
            {
                // Assumes triangulated OBJ
                for(int i = 1; i < 4; i++)
                {
                    String[] data = parts[i].split(mem, "/");

                    int p  = data[0].to_int()!! - 1;
                    int uv = data[1].to_int()!! - 1;
                    int n  = data[2].to_int()!! - 1;


                    Vec3 pos = positions[p];

                    float u = texcoords[(long)uv * 2];
                    float v = texcoords[(long)uv * 2 + 1];

                    Vec3 normal = normals[n];


                    // POSITION
                    vertices.push(pos.x);
                    vertices.push(pos.y);
                    vertices.push(pos.z);

                    // UV
                    vertices.push(u);
                    vertices.push(v);

                    // NORMAL
                    vertices.push(normal.x);
                    vertices.push(normal.y);
                    vertices.push(normal.z);


                    // Sequential index
                    indices.push((uint)indices.len());
                }
            }
        }


        // ----------------------------------------
        // CREATE GPU MESH
        // ----------------------------------------

        Mesh result = mesh::mesh_create(
            vertices.array_view(),
            indices.array_view()
        );


        positions.free();
        texcoords.free();
        normals.free();
        vertices.free();
        indices.free();

        return result;
    };
}

module engine::assets::asset_manager;

import std::io;
import std::collections::list;

import engine::graphics::mesh;
import engine::graphics::texture;

import engine::renderer::shader;
import engine::renderer::material;

struct AssetManager
{
	List{Mesh} meshes;
	List{Texture} textures;
	List{Shader} shaders;
	List{Material} materials;
}

fn AssetManager asset_manager_create()
{
	AssetManager manager;
	manager.meshes.init(mem);
	manager.textures.init(mem);
	manager.shaders.init(mem);
	manager.materials.init(mem);
	
	return manager;
}

fn void AssetManager.add_mesh(&self, Mesh mesh)
{
	self.meshes.push(mesh);
}

fn Mesh* AssetManager.get_mesh(&self, sz index)
{
	if (index >= self.meshes.size) {
		io::printf("Mesh index %d out of range. Mesh count %d", index, self.meshes.size);
		return null;
	}

	return self.meshes.get_ref(index);
}

fn void AssetManager.add_material(&self, Material material)
{
	self.materials.push(material);
}

fn Material* AssetManager.get_material(&self, sz index)
{
	if (index >= self.materials.size) {
		io::printf("Material index %d out of range. Material count %d", index, self.materials.size);
		return null;
	}
	return self.materials.get_ref(index);
}

fn void AssetManager.add_shader(&self, Shader shader)
{
	self.shaders.push(shader);
}

fn Shader* AssetManager.get_shader(&self, sz index)
{
	if (index >= self.shaders.size) {
		io::printf("Shader index %d out of range. Shader count %d", index, self.shaders.size);
		return null;
	}
	return self.shaders.get_ref(index);
}

fn void AssetManager.add_texture(&self, Texture texture)
{
	self.textures.push(texture);
}

fn Texture* AssetManager.get_texture(&self, sz index)
{
	if (index >= self.textures.size) {
		io::printf("Texture index %d out of range. Texture count %d", index, self.textures.size);
		return null;
	}
	return self.textures.get_ref(index);
}

fn void AssetManager.destroy(&self)
{
	self.meshes.free();
	self.textures.free();
	self.shaders.free();
	self.materials.free();
}


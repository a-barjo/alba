import { readFile } from "fs/promises";

// fetch user data
async function loadUser(id) {
	const res = await fetch(`/api/users/${id}`);
	if (!res.ok) throw new Error("fetch failed");

	const data = await res.json();
	return data.items.map(item => item.name);
}

class Cache {
	#store = new Map();

	get(key) {
		return this.#store.get(key);
	}
}

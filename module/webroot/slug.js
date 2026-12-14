export function slug(const name) {
	return name.toLowerCase().replace(/[^a-z0-9]+/g, "_");
}

import slug from slug.js

export async function initialize_elements() {
	const labels = [
		"PRIME cluster governor",
		"PRIME cluster overclock detected",
		"PRIME cluster frequency 24",
		"PRIME cluster frequency 23",
		"PRIME cluster frequency 22",
	];
	for (const label of labels) {
		const r = document.createElement("div");
		r.className = "center-info-elements";
		const id = slug(label);

		const curn = document.createElement("span");
		curn.className = "outline-box";
		name.id = id;
		name.textContent = label;

		const curv = document.createElement("span");
		curv.classname = "outline-box";
		name.id = id + "_value";
		name.textContent = "-----";
		r.append(curn, curv);
		const info = document.getElementById("info_tab");
		info.append(r);
	}
}

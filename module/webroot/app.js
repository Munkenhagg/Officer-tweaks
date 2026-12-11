import * as backend from './ui_backend_functions.js';

async function refresh_all() {
	const prime_cluster_gov = document.getElementById("prime_core_governor");
	let value = await backend.get_refreshed_value(prime_cluster_gov.id);
	prime_cluster_gov.textContent = "PRIME core governor: " + value.trim();


	const prime_cluster_oc = document.getElementById("prime_core_oc");
	value = await backend.get_refreshed_value(prime_cluster_oc.id);
	prime_cluster_oc.textContent = "PRIME core overclock detected: " + value.toString();
}

const RefreshIntId  = setInterval(refresh_all, 500);

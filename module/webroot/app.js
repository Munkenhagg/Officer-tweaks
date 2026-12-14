import * as backend from './ui_backend_functions.js';

async function refresh_all() {
	const prime_cluster_gov = document.getElementById("prime_cluster_governor");
	let value = await backend.get_refreshed_value(prime_cluster_gov.id);
	prime_cluster_gov.textContent = value.trim();


	const prime_cluster_oc = document.getElementById("prime_cluster_overclock_detected");
	value = await backend.get_refreshed_value(prime_cluster_oc.id);
	prime_cluster_oc.textContent = value.toString();
}

const RefreshIntId  = setInterval(refresh_all, 500);

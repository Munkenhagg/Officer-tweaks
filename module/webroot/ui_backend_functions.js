import { exec } from './shellksuexec.js';

export async function get_refreshed_value(value_identifier) {
	switch (value_identifier) {
		case "prime_cluster_governor": {
			const { stdout } = await exec('cat /sys/devices/system/cpu/cpufreq/policy6/scaling_governor');
			return stdout;
		}
		case "prime_cluster_ooverclock_detected": {
			const { stdout } = await exec('cat /sys/devices/system/cpu/cpufreq/policy6/scaling_available_frequencies');
			const freqs = stdout.trim().split(/\s+/);
			const oc = freqs.length > 21;
			return oc;
		}
	}
}

export function exec(command, options = {}) {
	return new Promise((resolve, reject) => {
		const cb = `exec_callback_${Date.now()}_${Math.random().toString(36).slice(2)}`;
		window[cb] = (errno, stdout, stderr) => {
			resolve({ errno, stdout, stderr });
			delete window[cb];
		};
		try {
			ksu.exec(command, JSON.stringify(options), cb);
		} catch (e) {
			reject(e);
			delete window[cb];
		}
	});
}

// Verify that Vulkan registry text preserves spacing and decodes each entity once.
module registryxml

import os
import rand

fn test_mixed_entities_are_decoded_once() {
	path := os.join_path(os.temp_dir(), 'vulkan-registry-' + rand.uuid_v4() + '.xml')
	defer { os.rm(path) or {} }
	os.write_file(path,
		'<registry vendor="Core &amp; Industrial &amp;lt;"><type> before &amp; &#65; <name>token</name> after </type></registry>')!
	root := read_mixed(path)!
	assert root.attributes['vendor'] == 'Core & Industrial &lt;'
	assert declaration_text(children(root, 'type')[0]) == ' before & A token after '
}

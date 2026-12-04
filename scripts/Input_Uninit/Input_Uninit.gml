function Input_Uninit() {
	var map = global._gmu_input;
	if (ds_exists(map, ds_type_map)) {
		repeat (ds_map_size(map)) {
			var key = ds_map_find_first(map);
			var list = map[? key];
			if (ds_exists(list, ds_type_list)) {
				Input_Unbind(key);
			} else {
				ds_map_delete(map, key);
			}
		}
		ds_map_destroy(map);
	}
	if (ds_exists(global._gmu_input_state_override, ds_type_map)) {
		ds_map_destroy(global._gmu_input_state_override);
	}
	return true;
}

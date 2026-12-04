function Anim_Uninit() {
	if (variable_global_exists("_gmu_anim_data") && ds_exists(global._gmu_anim_data, ds_type_map)) 
	ds_list_destroy(global._gmu_anim_list);
	var key=ds_map_find_first(global._gmu_anim_data);
	while(!is_undefined(key)){
		var list = global._gmu_anim_data[?key];
		if (ds_exists(list, ds_type_list)) {
			ds_list_destroy(list);
		}
		ds_map_delete(global._gmu_anim_data,key);
		key=ds_map_find_first(global._gmu_anim_data);
	}
	ds_map_destroy(global._gmu_anim_data);
}

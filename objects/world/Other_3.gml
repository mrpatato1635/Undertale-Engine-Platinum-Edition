Anim_Uninit();
Dialog_Uninit();
Item_Uninit();
Storage_Uninit();
Encounter_Uninit();
Lang_Uninit();
Input_Uninit();
Demo_Uninit();
if (variable_global_exists("_gmu_anim_data") && ds_exists(global._gmu_anim_data, ds_type_map))
{
	Anim_Uninit();
}
if (variable_global_exists("_gmu_input_map") && ds_exists(global._gmu_input_map, ds_type_map))
{
	Input_Uninit();
}
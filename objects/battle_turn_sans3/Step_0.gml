if start
	time++;
if time == 1
{
	// This Is A Example Of Platform Floor
     var plate=makeplatform(120,320,40,2,0,1,0)
}
if time == 150
{
	// This Code Might End The Turn 
	Battle_EndTurn()
	battle_enemy_sans.body_sprite = spr_sans_body
}
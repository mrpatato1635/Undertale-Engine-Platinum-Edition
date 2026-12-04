var time = 0
time += 1

if (time == 2)
    time = 1

if (time == 1)
{
    if (Player_GetHp() > 1)
    {
        Player_Hurt(1)
        Player_SetKr(Player_GetKr() + 1)
    }
    else
    {
        Player_SetKr(Player_GetKr() - 1)
    }
	
    audio_stop_sound(snd_hurt)
    audio_play_sound(snd_hurt, 0, false)
}

if (global.noobmode == 0)
    alarm[0] = 1
else
    alarm[0] = 2
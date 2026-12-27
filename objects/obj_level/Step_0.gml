global.ringFrame += 1 / 10.0;
if(global.ringFrame > 4)
	global.ringFrame = 0;


#region LMS
if(global.islms && !lsmus_isplaying && (global.music == -1 || audio_sound_get_gain(global.music) <= 0))
{
	var globalExe = (global.character == CHARACTER_EXE || global.player.revivalTimes >= 2);
	if(globalExe || global.player.hp == 0)
		exit;

	var val1 = 0;
	if(instance_exists(global.player) && !global.player.isDead)
	{
		switch(global.character)
		{
			default:
				val1 = 0;
				break;
			case CHARACTER_TAILS:
				val1 = 1;
				break;
			case CHARACTER_KNUX:
				val1 = 2;
				break;
			case CHARACTER_EGGMAN:
				val1 = 3;
				break;
			case CHARACTER_AMY:
				val1 = 4;
				break;
			case CHARACTER_CREAM:
				val1 = 5;
				break;
			case CHARACTER_SALLY:
				val1 = 6;
				break;
		}
	}

	var pack = cpacket_tcp(PacketType.CLIENT_GAME_SET_MUSLMS);
	buffer_write(pack, buffer_u16, val1);
	send_server_tcp(pack);
}
#endregion

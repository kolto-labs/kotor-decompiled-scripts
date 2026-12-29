void main()
{
	int nPlanet = GetRunScriptVar();
	if (nPlanet == 5)
	{
		PlayRoomAnimation("m12aa_01q", 9);
		SetGlobalBoolean("K_SPACE_SKYBOX_ON", FALSE);
	}
	else if (nPlanet == 15)
	{
		PlayRoomAnimation("m12aa_01q", 2);
	}
	else if (nPlanet == 20)
	{
		PlayRoomAnimation("m12aa_01q", 1);
	}
	else if (nPlanet == 25)
	{
		PlayRoomAnimation("m12aa_01q", 6);
	}
	else if (nPlanet == 30)
	{
		PlayRoomAnimation("m12aa_01q", 5);
	}
	else if (nPlanet == 35)
	{
		PlayRoomAnimation("m12aa_01q", 4);
	}
	else if (nPlanet == 40)
	{
		PlayRoomAnimation("m12aa_01q", 8);
	}
	else if (nPlanet == 45)
	{
		PlayRoomAnimation("m12aa_01q", 7);
	}
	else if (nPlanet == 50)
	{
		PlayRoomAnimation("m12aa_01q", 3);
	}
	else if (nPlanet > 50)
	{
		PlayRoomAnimation("m12aa_01q", 10);
	}
}

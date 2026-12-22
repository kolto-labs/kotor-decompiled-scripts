void main()
{
	int nYaw = FloatToInt(SWMG_GetPlayerOffset().z);
	string sDebug = "CurrentOrient Z: " + IntToString(nYaw);
	AurPostString(sDebug, 5, 5, 1.0);
	float fTurns = IntToFloat(nYaw) / 360.0;
	int nTurns = FloatToInt(fTurns);
	nYaw = FloatToInt((fTurns - IntToFloat(nTurns)) * 360.0);
	if (nYaw < 0)
		nYaw = 360 + nYaw;

	sDebug = "FinalOrient: " + IntToString(nYaw);
	AurPostString(sDebug, 5, 6, 1.0);
	string sAngle = IntToString(nYaw);
	string sAnimation = "";
	if (GetStringLength(sAngle) == 1)
		sAnimation = "HudRot_00" + sAngle;
	if (GetStringLength(sAngle) == 2)
		sAnimation = "HudRot_0" + sAngle;
	if (GetStringLength(sAngle) == 3)
		sAnimation = "HudRot_" + sAngle;
	SWMG_PlayAnimation(SWMG_GetPlayer(), sAnimation, TRUE, FALSE, TRUE);

	vector vEnemy = SWMG_GetPosition(SWMG_GetEnemy(0));
	if (GetGlobalLocation("K_LAST_LOCATION") != Location([0.0, 0.0, 0.0], 0.0))
	{
		if (GetGlobalNumber("505OND_START_SYNC") == 1)
		{
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop02", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop03", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop04", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop05", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop06", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop07", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop08", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop09", TRUE, FALSE, TRUE);
			SetGlobalNumber("505OND_START_SYNC", 2);
		}
		if (GetGlobalNumber("505OND_START_SYNC") == 0)
		{
			if (vEnemy != GetPositionFromLocation(GetGlobalLocation("K_LAST_LOCATION")))
				SetGlobalNumber("505OND_START_SYNC", 1);
		}
	}
	SetGlobalLocation("K_LAST_LOCATION", Location(vEnemy, 0.0));
}

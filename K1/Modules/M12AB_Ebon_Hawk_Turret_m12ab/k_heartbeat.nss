void main() {
	int nRotation = FloatToInt(SWMG_GetPlayerOffset().z);
	float fTurns = IntToFloat(nRotation) / 360.0;
	int nTurns = FloatToInt(fTurns);
	nRotation = FloatToInt((fTurns - IntToFloat(nTurns)) * 360.0);
	if (nRotation < 0) {
		nRotation = 360 + nRotation;
	}

	string sRotation = IntToString(nRotation);
	string sAnimation = "";
	if (GetStringLength(sRotation) == 1) {
		sAnimation = "HudRot_00" + sRotation;
	}
	if (GetStringLength(sRotation) == 2) {
		sAnimation = "HudRot_0" + sRotation;
	}
	if (GetStringLength(sRotation) == 3) {
		sAnimation = "HudRot_" + sRotation;
	}
	SWMG_PlayAnimation(SWMG_GetPlayer(), sAnimation, TRUE, FALSE, FALSE);

	vector vPosition = SWMG_GetPosition(SWMG_GetEnemy(0));
	if (GetGlobalLocation("K_LAST_LOCATION") != Location([0.0,0.0,0.0], 0.0)) {
		if (GetGlobalNumber("M12AB_START_SYNC") == 1) {
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop02", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop03", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop04", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop05", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop06", TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop07", TRUE, FALSE, TRUE);
			SetGlobalNumber("M12AB_START_SYNC", 2);
		}
		if (GetGlobalNumber("M12AB_START_SYNC") == 0) {
			if (vPosition != GetPositionFromLocation(GetGlobalLocation("K_LAST_LOCATION"))) {
				SetGlobalNumber("M12AB_START_SYNC", 1);
			}
		}
	}
	SetGlobalLocation("K_LAST_LOCATION", Location(vPosition, 0.0));
}

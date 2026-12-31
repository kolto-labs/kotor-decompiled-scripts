int StartingConditional() {
	int nSpeedUpgrade = 0;
	int nAccelUpgrade = 0;
	float fSpeed1 = 35.0;
	float fSpeed2 = 60.0;
	float fSpeed3 = 100.0;
	float fSpeed4 = 150.0;
	float fSpeed5 = 210.0;
	float fAccel1 = (-35.0);
	float fAccel2 = (-22.0);
	float fAccel3 = (-16.0);
	float fAccel4 = (-12.0);
	float fAccel5 = (-10.0);
	object oSound;
	nSpeedUpgrade = SWMG_GetSwoopUpgrade(0);
	nAccelUpgrade = SWMG_GetSwoopUpgrade(1);
	float fSpeedScale = (1.0 + (IntToFloat(nSpeedUpgrade) * 0.2));
	float fAccelScale = (1.0 + (0.5 * IntToFloat(nAccelUpgrade)));
	int nGear = GetGlobalNumber("MIN_RACE_GEAR");
	float fSpeed = SWMG_GetPlayerSpeed();
	int nOldGear = nGear;
	if ((nGear == (-1))) {
		oSound = GetObjectByTag("Penalty", 0);
		SoundObjectPlay(oSound);
	}
	else {
		if ((nGear == 0)) {
			nGear = 0;
			SWMG_SetPlayerMinSpeed((fSpeed1 * fSpeedScale));
			SWMG_SetPlayerMaxSpeed(((fSpeed1 * 2) * fSpeedScale));
			SWMG_SetPlayerAccelerationPerSecond((fAccel1 * fAccelScale));
			vector vTunnelNeg;
			vTunnelNeg.x = (-20.0);
			vTunnelNeg.y = 3.0;
			vTunnelNeg.z = 0.0;
			SWMG_SetPlayerTunnelPos([20.0, 3.0, 50.0]);
			SWMG_SetPlayerTunnelNeg(vTunnelNeg);
		}
		else {
			if ((nGear == 1)) {
				if ((fSpeed <= fSpeed1)) {
					nGear = (nGear - 1);
					SWMG_SetPlayerMinSpeed((fSpeed1 * fSpeedScale));
					SWMG_SetPlayerMaxSpeed(((fSpeed1 * 2) * fSpeedScale));
					SWMG_SetPlayerAccelerationPerSecond((fAccel1 * fAccelScale));
				}
				else {
					if ((fSpeed > fSpeed1)) {
						SWMG_SetPlayerAccelerationPerSecond((fAccel1 * fAccelScale));
					}
					else {
						SWMG_SetPlayerAccelerationPerSecond(0.0);
					}
				}
			}
			else {
				if ((nGear == 2)) {
					if ((fSpeed <= fSpeed2)) {
						nGear = (nGear - 1);
						SWMG_SetPlayerMinSpeed((fSpeed1 * fSpeedScale));
						SWMG_SetPlayerMaxSpeed(((fSpeed1 * 1.9) * fSpeedScale));
						SWMG_SetPlayerAccelerationPerSecond(((fAccel1 * fAccelScale) * fAccelScale));
					}
					else {
						if ((fSpeed > fSpeed2)) {
							SWMG_SetPlayerAccelerationPerSecond((fAccel2 * fAccelScale));
						}
						else {
							SWMG_SetPlayerAccelerationPerSecond(0.0);
						}
					}
				}
				else {
					if ((nGear == 3)) {
						if ((fSpeed <= fSpeed3)) {
							nGear = (nGear - 1);
							SWMG_SetPlayerMinSpeed((fSpeed2 * fSpeedScale));
							SWMG_SetPlayerMaxSpeed(((fSpeed2 * 1.5) * fSpeedScale));
							SWMG_SetPlayerAccelerationPerSecond(((fAccel2 * fAccelScale) * fAccelScale));
						}
						else {
							if ((fSpeed > fSpeed3)) {
								SWMG_SetPlayerAccelerationPerSecond((fAccel3 * fAccelScale));
							}
							else {
								SWMG_SetPlayerAccelerationPerSecond(0.0);
							}
						}
					}
					else {
						if ((nGear == 4)) {
							if ((fSpeed <= fSpeed4)) {
								nGear = (nGear - 1);
								SWMG_SetPlayerMinSpeed((fSpeed3 * fSpeedScale));
								SWMG_SetPlayerMaxSpeed(((fSpeed3 * 2) * fSpeedScale));
								SWMG_SetPlayerAccelerationPerSecond(((fAccel3 * fAccelScale) * fAccelScale));
							}
							else {
								if ((fSpeed > fSpeed4)) {
									SWMG_SetPlayerAccelerationPerSecond((fAccel4 * fAccelScale));
								}
								else {
									SWMG_SetPlayerAccelerationPerSecond(0.0);
								}
							}
						}
						else {
							if ((nGear == 5)) {
								if ((fSpeed <= fSpeed5)) {
									nGear = (nGear - 1);
									SWMG_SetPlayerMinSpeed((fSpeed4 * fSpeedScale));
									SWMG_SetPlayerMaxSpeed(((fSpeed4 * 2) * fSpeedScale));
									SWMG_SetPlayerAccelerationPerSecond(((fAccel4 * fAccelScale) * fAccelScale));
								}
								else {
									if ((fSpeed > fSpeed5)) {
										SWMG_SetPlayerAccelerationPerSecond((fAccel5 * fAccelScale));
									}
									else {
										SWMG_SetPlayerAccelerationPerSecond(0.0);
									}
								}
							}
						}
					}
				}
			}
		}
	}
	SetGlobalNumber("MIN_RACE_GEAR", nGear);
	if ((nOldGear != nGear)) {
		if ((nGear == 1)) {
			oSound = GetObjectByTag("Idle", 0);
			SoundObjectFadeAndStop(oSound, 0.5);
			oSound = GetObjectByTag("Shift1", 0);
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Engine01", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "gear1", 0, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, "gear1l", 1, 0, 1);
		}
		if ((nGear == 2)) {
			oSound = GetObjectByTag("Engine01", 0);
			SoundObjectFadeAndStop(oSound, 0.5);
			oSound = GetObjectByTag("Shift2", 0);
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Engine02", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "gear2", 0, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, "gear2l", 1, 0, 1);
		}
		if ((nGear == 3)) {
			oSound = GetObjectByTag("Engine02", 0);
			SoundObjectFadeAndStop(oSound, 0.5);
			oSound = GetObjectByTag("Shift3", 0);
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Engine03", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "gear3", 0, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, "gear3l", 1, 0, 1);
		}
		if ((nGear == 4)) {
			oSound = GetObjectByTag("Engine03", 0);
			SoundObjectFadeAndStop(oSound, 0.5);
			oSound = GetObjectByTag("Shift4", 0);
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Engine04", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "gear4", 0, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, "gear4l", 1, 0, 1);
		}
		if ((nGear == 5)) {
			oSound = GetObjectByTag("Engine04", 0);
			SoundObjectFadeAndStop(oSound, 0.5);
			oSound = GetObjectByTag("Shift5", 0);
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Engine05", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "gear5", 0, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, "gear5l", 1, 0, 1);
		}
	}
	return 0;
}

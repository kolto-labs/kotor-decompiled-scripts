#include "k_inc_utility"
#include "k_inc_debug"

int CalculateRaceScore(int nMinutes, int nSeconds, int nFractions) {
	return nMinutes * 10000 + nSeconds * 100 + nFractions;
}

int StartingConditional() {
	float fSpeed1 = 35.0;
	float fSpeed2 = 60.0;
	float fSpeed3 = 100.0;
	float fSpeed4 = 150.0;
	float fSpeed5 = 210.0;
	float fSpeed;
	int nWindVolume;
	float fMeter;
	float fCameraShake;
	vector vTunnel;
	string sAnimation;
	string sMilSecOne;
	string sMilSecTen;
	string sSecOne;
	string sSecTen;
	string sMinOne;
	string sMinTen;
	int nGear = GetGlobalNumber("MIN_RACE_GEAR");
	float fPreviousMeter = IntToFloat(GetGlobalNumber("MIN_TENTH_GEAR"));
	object oSound;
	if (GetTimeHour() < 24 && nGear == -6) {
		SetGlobalNumber("MIN_TIME_MIL", GetTimeMillisecond() / 10);
		SetGlobalNumber("MIN_TIME_SEC", GetTimeSecond());
		SetGlobalNumber("MIN_TIME_MIN", GetTimeMinute());
		SetGlobalNumber("MIN_TIME_HOUR", GetTimeHour());
		nGear = -5;
		SetGlobalNumber("MIN_RACE_GEAR", nGear);
	}

	int nStartFractions = GetGlobalNumber("MIN_TIME_MIL");
	int nStartSeconds = GetGlobalNumber("MIN_TIME_SEC");
	int nStartMinutes = GetGlobalNumber("MIN_TIME_MIN");
	int nStartHours = GetGlobalNumber("MIN_TIME_HOUR");
	int nCurrentFractions = GetTimeMillisecond() / 10;
	int nCurrentSeconds = GetTimeSecond();
	int nCurrentMinutes = GetTimeMinute();
	int nCurrentHours = GetTimeHour();
	float fStartTime = 0.0;
	fStartTime = fStartTime + (nStartFractions / 100.0 + nStartSeconds + nStartMinutes * 60 + nStartHours * 2 * 60);
	float fCurrentTime = 0.0;
	if (nCurrentHours < nStartHours) {
		nCurrentHours = nCurrentHours + 24;
	}
	fCurrentTime = fCurrentTime + (nCurrentFractions / 100.0 + nCurrentSeconds + nCurrentMinutes * 60 + nCurrentHours * 2 * 60);
	float fElapsed = fCurrentTime - fStartTime;

	fSpeed = SWMG_GetPlayerSpeed();
	oSound = GetObjectByTag("Wind");
	int nVolume = FloatToInt(fSpeed / 4.0);
	SoundObjectSetVolume(oSound, nVolume);
	if (nGear < 0) {
		if (fElapsed > 0.1 && nGear == -5) {
			SWMG_PlayAnimation(OBJECT_SELF, "S3", FALSE, FALSE, TRUE);
			SetGlobalNumber("MIN_RACE_GEAR", -4);
			oSound = GetObjectByTag("PowerUp");
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Idle");
			SoundObjectPlay(oSound);
		}
		if (fElapsed > 1.0 && nGear == -4) {
			SetGlobalNumber("MIN_RACE_GEAR", -3);
			ShowTutorialWindow(FALSE);
		}
		if (fElapsed > 3.0 && nGear == -3) {
			oSound = GetObjectByTag("S1");
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "S2", FALSE, FALSE, TRUE);
			SetGlobalNumber("MIN_RACE_GEAR", -2);
		}
		if (fElapsed > 4.0 && nGear == -2) {
			oSound = GetObjectByTag("S1");
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "S1", FALSE, FALSE, TRUE);
			SetGlobalNumber("MIN_RACE_GEAR", -1);
		}
		if (fElapsed > 5.0 && nGear == -1) {
			oSound = GetObjectByTag("Go");
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "SGo", FALSE, FALSE, TRUE);
			SetGlobalNumber("MIN_TIME_MIL", GetTimeMillisecond() / 10);
			SetGlobalNumber("MIN_TIME_SEC", GetTimeSecond());
			SetGlobalNumber("MIN_TIME_MIN", GetTimeMinute());
			SetGlobalNumber("MIN_TIME_HOUR", GetTimeHour());
			SetGlobalNumber("MIN_RACE_GEAR", 0);
		}
	}

	float fDistance = SWMG_GetPosition(OBJECT_SELF).y;
	if (nGear > -1) {
		oSound = GetObjectByTag("Wind");
		nWindVolume = FloatToInt(fSpeed / 200.0 * 127.0);
		SoundObjectSetVolume(oSound, nWindVolume);
		if (fDistance > 3800.0) {
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL1");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL2");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL3");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL4");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL5");
			SWMG_PlayAnimation(OBJECT_SELF, "cDistL0", FALSE, FALSE, FALSE);
			if (nGear < 6) {
				oSound = GetObjectByTag("PowerDown01");
				SoundObjectPlay(oSound);
				SWMG_SetPlayerMinSpeed(0.0);
				SWMG_SetPlayerMaxSpeed(0.0);
				SWMG_SetPlayerAccelerationPerSecond(fSpeed / 3.0);
				vTunnel = SWMG_GetPosition(OBJECT_SELF);
				vTunnel.x = vTunnel.x - 100.0;
				vTunnel.y = 0.0;
				vTunnel.z = 0.0;
				SWMG_SetPlayerTunnelNeg(vTunnel);
				SWMG_SetPlayerTunnelPos(vTunnel);
				SWMG_PlayAnimation(OBJECT_SELF, "downthrust", FALSE, FALSE, TRUE);
				SWMG_PlayAnimation(OBJECT_SELF, "endloop", TRUE, FALSE, TRUE);
				SetGlobalNumber("MIN_RACE_GEAR", 6);
				SWMG_PlayAnimation(OBJECT_SELF, "meter0", FALSE, FALSE, TRUE);
				oSound = GetObjectByTag("Engine02");
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Engine03");
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Engine04");
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Engine05");
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Idle");
				SoundObjectPlay(oSound);
				SetGlobalFadeOut(1.5, 1.0);
				SetGlobalBoolean("TAR_SWOOP_RUN", TRUE);
				AssignCommand(GetFirstPC(), DelayCommand(3.0, StartNewModule("tar_m03af", "tar03_wpmechanic")));
			}
		}
		else {
			string sElapsed = FloatToString(fElapsed, 9, 2);
			int nElapsed = FloatToInt(fElapsed);
			string sFractions = IntToString(FloatToInt((fElapsed - nElapsed) * 100.0));
			string sSeconds = IntToString(FloatToInt((IntToFloat(nElapsed) / 60.0 - nElapsed / 60) * 60.0));
			string sMinutes = IntToString(nElapsed / 60);
			SetGlobalNumber("TAR_SWOOP_MIN", nElapsed / 60);
			SetGlobalNumber("TAR_SWOOP_SEC", FloatToInt((IntToFloat(nElapsed) / 60.0 - nElapsed / 60) * 60.0));
			SetGlobalNumber("TAR_SWOOP_MSEC", FloatToInt((fElapsed - nElapsed) * 100.0));

			if (CalculateRaceScore(GetGlobalNumber("TAR_SWOOP_MIN"), GetGlobalNumber("TAR_SWOOP_SEC"), GetGlobalNumber("TAR_SWOOP_MSEC")) >
				CalculateRaceScore(GetGlobalNumber("TAR_SWOOP_MIN_BEAT"), GetGlobalNumber("TAR_SWOOP_SEC_BEAT"), GetGlobalNumber("TAR_SWOOP_MSEC_BEAT")) &&
				GetGlobalNumber("Tar_SwoopRaceCounter") == 5 && !GetGlobalBoolean("TAR_RACEMOVIE")) {
				SetGlobalBoolean("TAR_RACEMOVIE", TRUE);
				Db_PostString("PLAYING NEW MOVIE..." + IntToString(GetGlobalBoolean("TAR_RACEMOVIE")), 5, 5, 5.0);
				SetGlobalFadeOut(0.0, 0.0);
				PlayMovie("01g");
				EndGame(FALSE);
			}
			if (GetStringLength(sFractions) == 1) {
				sMilSecOne = sFractions;
				sMilSecTen = "0";
			}
			else {
				sMilSecOne = GetSubString(sFractions, 1, 1);
				sMilSecTen = GetSubString(sFractions, 0, 1);
			}
			if (GetStringLength(sSeconds) == 1) {
				sSecOne = sSeconds;
				sSecTen = "0";
			}
			else {
				sSecOne = GetSubString(sSeconds, 1, 1);
				sSecTen = GetSubString(sSeconds, 0, 1);
			}
			if (GetStringLength(sMinutes) == 1) {
				sMinOne = sMinutes;
				sMinTen = "0";
			}
			else {
				sMinOne = GetSubString(sMinutes, 1, 1);
				sMinTen = GetSubString(sMinutes, 0, 1);
			}
			sMilSecOne = "MilSecOne" + sMilSecOne;
			sMilSecTen = "MilSecTen" + sMilSecTen;
			sSecOne = "SecOne" + sSecOne;
			sSecTen = "SecTen" + sSecTen;
			sMinOne = "MinOne" + sMinOne;
			sMinTen = "MinTen" + sMinTen;
			SWMG_PlayAnimation(OBJECT_SELF, sMilSecOne, TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(OBJECT_SELF, sMilSecTen, TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(OBJECT_SELF, sSecOne, TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(OBJECT_SELF, sSecTen, TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(OBJECT_SELF, sMinOne, TRUE, FALSE, TRUE);
			SWMG_PlayAnimation(OBJECT_SELF, sMinTen, TRUE, FALSE, TRUE);
			if (nGear == 0) {
				fMeter = 0.0;
			}
			else if (nGear == 1) {
				fMeter = fSpeed / fSpeed2 * 8.0;
			}
			else if (nGear == 2) {
				fMeter = (fSpeed - fSpeed2) / (fSpeed3 - fSpeed2) * 8.0;
			}
			else if (nGear == 3) {
				fMeter = (fSpeed - fSpeed3) / (fSpeed4 - fSpeed3) * 8.0;
			}
			else if (nGear == 4) {
				fMeter = (fSpeed - fSpeed4) / (fSpeed5 - fSpeed4) * 8.0;
			}
			else if (nGear == 5) {
				fMeter = (fSpeed - fSpeed5) / fSpeed5 * 2 * 8.0;
			}
			if (fMeter < 0.0) {
				fMeter = 0.0;
			}
			else if (fMeter > 9.0) {
				fMeter = 9.0;
			}
			sAnimation = "meter" + FloatToString(fMeter, 1, 0);
			sAnimation = GetSubString(sAnimation, 0, GetStringLength(sAnimation) - 1);
			SWMG_PlayAnimation(OBJECT_SELF, sAnimation, FALSE, FALSE, TRUE);
			if (nGear == 1) {
				oSound = GetObjectByTag("Engine01");
			}
			if (nGear == 2) {
				oSound = GetObjectByTag("Engine02");
			}
			if (nGear == 3) {
				oSound = GetObjectByTag("Engine03");
			}
			if (nGear == 4) {
				oSound = GetObjectByTag("Engine04");
			}
			if (nGear == 5) {
				oSound = GetObjectByTag("Engine05");
			}
			SoundObjectSetFixedVariance(oSound, fMeter / 3.0 + 1);
			SetGlobalNumber("MIN_TENTH_GEAR", FloatToInt(fMeter));
		}
	}

	fCameraShake = (fSpeed - 50.0) / 150.0 * 5;
	if (fCameraShake < 1.0) {
		fCameraShake = 1.0;
	}
	else if (fCameraShake > 5.0) {
		fCameraShake = 5.0;
	}
	if (fSpeed < 300.0) {
		SWMG_SetLateralAccelerationPerSecond(fSpeed);
	}
	else {
		SWMG_SetLateralAccelerationPerSecond(300.0);
	}
	if (fSpeed < 150.0) {
		SWMG_SetSpeedBlurEffect(FALSE, 0.0);
	}
	else {
		SWMG_SetSpeedBlurEffect(TRUE, (fSpeed - 149.0) / 300.0);
	}
	sAnimation = "camshake" + FloatToString(fCameraShake, 1, 0);
	sAnimation = GetSubString(sAnimation, 0, GetStringLength(sAnimation) - 1);
	SWMG_PlayAnimation(OBJECT_SELF, sAnimation, TRUE, FALSE, FALSE);
	if (3800.0 > fDistance) {
		sAnimation = "cDistL" + FloatToString(fCameraShake, 1, 0);
		sAnimation = GetSubString(sAnimation, 0, GetStringLength(sAnimation) - 1);
		SWMG_PlayAnimation(OBJECT_SELF, sAnimation, TRUE, FALSE, TRUE);
	}
	return FALSE;
}

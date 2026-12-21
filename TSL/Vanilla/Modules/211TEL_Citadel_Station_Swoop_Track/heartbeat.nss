#include "k_inc_gensupport"

int StartingConditional() {
	float fGear1Speed = 35.0;
	float fGear2Speed = 60.0;
	float fGear3Speed = 100.0;
	float fGear4Speed = 150.0;
	float fGear5Speed = 210.0;
	float fSpeed;
	int nWindVolume;
	float fMeter;
	float fCameraShake;
	vector vTunnel;
	string sAnimation;
	string sFractionOne;
	string sFractionTen;
	string sSecondOne;
	string sSecondTen;
	string sMinuteOne;
	string sMinuteTen;
	int nGear = GetGlobalNumber("MIN_RACE_GEAR");
	float fPreviousMeter = IntToFloat(GetGlobalNumber("MIN_TENTH_GEAR"));
	object oSound;
	float fDistance = SWMG_GetPosition(OBJECT_SELF).y;
	if (GetTimeHour() < 24 && nGear == -5) {
		SetGlobalNumber("MIN_TIME_MIL", GetTimeMillisecond() / 10);
		SetGlobalNumber("MIN_TIME_SEC", GetTimeSecond());
		SetGlobalNumber("MIN_TIME_MIN", GetTimeMinute());
		SetGlobalNumber("MIN_TIME_HOUR", GetTimeHour());
		nGear = -4;
		SetGlobalNumber("MIN_RACE_GEAR", nGear);
	}
	int nStartFractions = GetGlobalNumber("MIN_TIME_MIL");
	int nStartSeconds = GetGlobalNumber("MIN_TIME_SEC");
	int nStartMinutes = GetGlobalNumber("MIN_TIME_MIN");
	int nStartHours = GetGlobalNumber("MIN_TIME_HOUR");
	int nLap = GetGlobalNumber("MIN_RACE_LAP");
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
	oSound = GetObjectByTag("Wind", 0);
	int nInitialWindVolume = FloatToInt(fSpeed / 4.0);
	SoundObjectSetVolume(oSound, nInitialWindVolume);
	if (nGear < 0) {
		if (fElapsed > 0.100000001490116 && nGear == -4) {
			SWMG_PlayAnimation(OBJECT_SELF, "S3", 0, 0, 1);
			SetGlobalNumber("MIN_RACE_GEAR", -3);
			oSound = GetObjectByTag("PowerUp", 0);
			SoundObjectPlay(oSound);
			oSound = GetObjectByTag("Idle", 0);
			SoundObjectPlay(oSound);
		}
		if (fElapsed > 3.0 && nGear == -3) {
			oSound = GetObjectByTag("S1", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "S2", 0, 0, 1);
			SetGlobalNumber("MIN_RACE_GEAR", -2);
		}
		if (fElapsed > 4.0 && nGear == -2) {
			oSound = GetObjectByTag("S1", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "S1", 0, 0, 1);
			SetGlobalNumber("MIN_RACE_GEAR", -1);
		}
		if (fElapsed > 5.0 && nGear == -1) {
			oSound = GetObjectByTag("Go", 0);
			SoundObjectPlay(oSound);
			SWMG_PlayAnimation(OBJECT_SELF, "SGo", 0, 0, 1);
			SetGlobalNumber("MIN_TIME_MIL", GetTimeMillisecond() / 10);
			SetGlobalNumber("MIN_TIME_SEC", GetTimeSecond());
			SetGlobalNumber("MIN_TIME_MIN", GetTimeMinute());
			SetGlobalNumber("MIN_TIME_HOUR", GetTimeHour());
			SetGlobalNumber("MIN_RACE_GEAR", 0);
		}
		return 0;
	}
	if (fElapsed > 1.0 && nGear >= 1) {
		SetLocalNumber(GetObjectByTag("racedialog", 0), 12, 1);
	}
	if (nGear > -1) {
		oSound = GetObjectByTag("Wind", 0);
		nWindVolume = FloatToInt(fSpeed / 200.0 * 127.0);
		SoundObjectSetVolume(oSound, nWindVolume);
		if (fSpeed < 0.0) {
			if (fDistance < 0.0) {
				fSpeed = 0.0;
			}
			else {
				fSpeed = fSpeed + 1.0;
			}
		}
		SWMG_SetPlayerSpeed(fSpeed);
		int nRemainingHPPercent = GetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD);
		int bQuitRace = GetGlobalBoolean("GBL_QUIT_SWOOP");
		if ((fDistance > 6000.0 || nRemainingHPPercent <= 0) || bQuitRace) {
			if (bQuitRace) {
				SetGlobalBoolean("GBL_QUIT_SWOOP", 0);
				SetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD, 0);
				SetGlobalBoolean("FORFEIT_SWOOPRACE", 1);
			}
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL1");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL2");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL3");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL4");
			SWMG_RemoveAnimation(OBJECT_SELF, "cDistL5");
			SWMG_PlayAnimation(OBJECT_SELF, "cDistL0", 0, 0, 0);
			if (nRemainingHPPercent <= 0 || bQuitRace) {
				SetGlobalNumber("211TEL_SWOOP_MIN", 59);
				SetGlobalNumber("211TEL_SWOOP_SEC", 59);
				SetGlobalNumber("211TEL_SWOOP_MSEC", 99);
			}
			if (nGear < 6) {
				oSound = GetObjectByTag("PowerDown01", 0);
				SoundObjectPlay(oSound);
				SWMG_SetPlayerMinSpeed(0.0);
				SWMG_SetPlayerMaxSpeed(0.0);
				SWMG_SetPlayerAccelerationPerSecond(fSpeed);
				vTunnel = SWMG_GetPosition(OBJECT_SELF);
				vTunnel.x = vTunnel.x;
				vTunnel.y = 0.0;
				vTunnel.z = 0.0;
				SWMG_SetPlayerTunnelNeg(vTunnel);
				SWMG_SetPlayerTunnelPos(vTunnel);
				SWMG_PlayAnimation(OBJECT_SELF, "downthrust", 0, 0, 1);
				SWMG_PlayAnimation(OBJECT_SELF, "endloop", 1, 0, 1);
				SetGlobalNumber("MIN_RACE_GEAR", 6);
				SWMG_PlayAnimation(OBJECT_SELF, "meter0", 0, 0, 1);
				oSound = GetObjectByTag("Engine02", 0);
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Engine03", 0);
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Engine04", 0);
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Engine05", 0);
				SoundObjectFadeAndStop(oSound, 0.5);
				oSound = GetObjectByTag("Idle", 0);
				SoundObjectPlay(oSound);
				object oRacedialog = GetObjectByTag("racedialog", 0);
				SetGlobalFadeOut(2.0, 1.0, 0.0, 0.0, 0.0);
				SetFadeUntilScript();
				AssignCommand(oRacedialog, DelayCommand(3.0, StartNewModule("207TEL", "211TEL_Swoop_Return", "", "", "", "", "", "")));
			}
		}
		else {
			string sElapsedText = FloatToString(fElapsed, 9, 2);
			int nElapsedSeconds = FloatToInt(fElapsed);
			string sFractions = IntToString(FloatToInt((fElapsed - nElapsedSeconds) * 100.0));
			string sSeconds = IntToString(FloatToInt((IntToFloat(nElapsedSeconds) / 60.0 - nElapsedSeconds / 60) * 60.0));
			string sMinutes = IntToString(nElapsedSeconds / 60);
			int nElapsedWholeSeconds = FloatToInt(fElapsed);
			SetGlobalNumber("211TEL_SWOOP_MIN", nElapsedSeconds / 60);
			SetGlobalNumber("211TEL_SWOOP_SEC", FloatToInt((IntToFloat(nElapsedSeconds) / 60.0 - nElapsedSeconds / 60) * 60.0));
			SetGlobalNumber("211TEL_SWOOP_MSEC", FloatToInt((fElapsed - nElapsedSeconds) * 100.0));
			if (GetStringLength(sFractions) == 1) {
				sFractionOne = sFractions;
				sFractionTen = "0";
			}
			else {
				sFractionOne = GetSubString(sFractions, 1, 1);
				sFractionTen = GetSubString(sFractions, 0, 1);
			}
			if (GetStringLength(sSeconds) == 1) {
				sSecondOne = sSeconds;
				sSecondTen = "0";
			}
			else {
				sSecondOne = GetSubString(sSeconds, 1, 1);
				sSecondTen = GetSubString(sSeconds, 0, 1);
			}
			if (GetStringLength(sMinutes) == 1) {
				sMinuteOne = sMinutes;
				sMinuteTen = "0";
			}
			else {
				sMinuteOne = GetSubString(sMinutes, 1, 1);
				sMinuteTen = GetSubString(sMinutes, 0, 1);
			}
			sFractionOne = "MilSecOne" + sFractionOne;
			sFractionTen = "MilSecTen" + sFractionTen;
			sSecondOne = "SecOne" + sSecondOne;
			sSecondTen = "SecTen" + sSecondTen;
			sMinuteOne = "MinOne" + sMinuteOne;
			sMinuteTen = "MinTen" + sMinuteTen;
			SWMG_PlayAnimation(OBJECT_SELF, sFractionOne, 1, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, sFractionTen, 1, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, sSecondOne, 1, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, sSecondTen, 1, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, sMinuteOne, 1, 0, 1);
			SWMG_PlayAnimation(OBJECT_SELF, sMinuteTen, 1, 0, 1);
			if (nGear == 0) {
				fMeter = 0.0;
			}
			else if (nGear == 1) {
					fMeter = fSpeed / fGear2Speed * 8.0;
			}
			else if (nGear == 2) {
					fMeter = (fSpeed - fGear2Speed) / (fGear3Speed - fGear2Speed) * 8.0;
			}
			else if (nGear == 3) {
					fMeter = (fSpeed - fGear3Speed) / (fGear4Speed - fGear3Speed) * 8.0;
			}
			else if (nGear == 4) {
					fMeter = (fSpeed - fGear4Speed) / (fGear5Speed - fGear4Speed) * 8.0;
			}
			else if (nGear == 5) {
					fMeter = (fSpeed - fGear5Speed) / fGear5Speed * 2 * 8.0;
			}
			if (fMeter < 0.0) {
				fMeter = 0.0;
			}
			else if (fMeter > 9.0) {
					fMeter = 9.0;
			}
			if (fMeter >= 8.0 && nGear == 5) {
				fMeter = 8.0;
			}
			sAnimation = "meter" + FloatToString(fMeter, 1, 0);
			sAnimation = GetSubString(sAnimation, 0, GetStringLength(sAnimation) - 1);
			SWMG_PlayAnimation(OBJECT_SELF, sAnimation, 0, 0, 1);
			if (nGear == 1) {
				oSound = GetObjectByTag("Engine01", 0);
			}
			if (nGear == 2) {
				oSound = GetObjectByTag("Engine02", 0);
			}
			if (nGear == 3) {
				oSound = GetObjectByTag("Engine03", 0);
			}
			if (nGear == 4) {
				oSound = GetObjectByTag("Engine04", 0);
			}
			if (nGear == 5) {
				oSound = GetObjectByTag("Engine05", 0);
			}
			SoundObjectSetFixedVariance(oSound, fMeter / 3.0 + 1);
			SetGlobalNumber("MIN_TENTH_GEAR", FloatToInt(fMeter));
		}
	}
	if (SWMG_GetPlayerAccelerationPerSecond() < 0.0) {
		if (SWMG_GetPlayerMinSpeed() >= SWMG_GetPlayerSpeed()) {
			SWMG_SetPlayerAccelerationPerSecond(0.0);
		}
	}
	fCameraShake = (fSpeed - 50.0) / 150.0 * 5;
	if (fCameraShake < 1.0) {
		fCameraShake = 1.0;
	}
	else if (fCameraShake > 5.0) {
			fCameraShake = 5.0;
	}
	if (fSpeed < 0.0) {
		SWMG_SetLateralAccelerationPerSecond(-fSpeed);
	}
	else if (fSpeed < 300.0) {
			SWMG_SetLateralAccelerationPerSecond(fSpeed);
	}
	else {
		SWMG_SetLateralAccelerationPerSecond(300.0);
	}
	if (fSpeed < 150.0) {
		SWMG_SetSpeedBlurEffect(0, 0.0);
	}
	else {
		SWMG_SetSpeedBlurEffect(1, (fSpeed - 149.0) / 350.0);
	}
	sAnimation = "camshake" + FloatToString(fCameraShake, 1, 0);
	sAnimation = GetSubString(sAnimation, 0, GetStringLength(sAnimation) - 1);
	SWMG_PlayAnimation(OBJECT_SELF, sAnimation, 1, 0, 0);
	if (6000.0 > fDistance) {
		sAnimation = "cDistL" + FloatToString(fCameraShake, 1, 0);
		sAnimation = GetSubString(sAnimation, 0, GetStringLength(sAnimation) - 1);
		SWMG_PlayAnimation(OBJECT_SELF, sAnimation, 1, 0, 1);
	}
	return 0;
}

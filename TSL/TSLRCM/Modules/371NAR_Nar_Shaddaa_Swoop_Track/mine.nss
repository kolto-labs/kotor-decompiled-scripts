#include "k_inc_gensupport"

int StartingConditional() {
	object oPlayer = SWMG_GetPlayer();
	int nGear = GetGlobalNumber("MIN_RACE_GEAR");
	if (((nGear > 0) && (!SWMG_GetIsInvulnerable(oPlayer)))) {
		int nDamage = 100;
		object oSound = GetObjectByTag("Damage", 0);
		SoundObjectPlay(oSound);
		object oSwoop = SWMG_GetPlayer();
		location lImpact;
		vector vPosition = SWMG_GetPosition(oSwoop);
		lImpact = Location(vPosition, 0.0);
		ApplyEffectAtLocation(0, EffectVisualEffect(1044, 0), lImpact, 0.0);
		SWMG_DestroyMiniGameObject(OBJECT_SELF);
		SWMG_PlayAnimation(oSwoop, "", 0, 0, 0);
		int nOldGear = GetGlobalNumber("MIN_RACE_GEAR");
		int nNewGear = (nOldGear - 2);
		if ((nNewGear < 1)) {
			nNewGear = 1;
		}
		oSound = GetObjectByTag(("Engine0" + IntToString(nOldGear)), 0);
		SoundObjectFadeAndStop(oSound, 0.5);
		SetGlobalNumber("MIN_RACE_GEAR", nNewGear);
		int nSpeedUpgrade = 0;
		int nAccelUpgrade = 0;
		float fSpeed1 = 35.0;
		float fSpeed2 = 60.0;
		float fSpeed3 = 100.0;
		float fSpeed4 = 150.0;
		float fSpeed5 = 210.0;
		float fAccel1 = 20.0;
		float fAccel2 = 8.0;
		float fAccel3 = 6.0;
		float fAccel4 = 3.0;
		float fAccel5 = 2.0;
		nSpeedUpgrade = SWMG_GetSwoopUpgrade(0);
		nAccelUpgrade = SWMG_GetSwoopUpgrade(1);
		float fSpeedScale = (1.0 + (IntToFloat(nSpeedUpgrade) * 0.2));
		float fAccelScale = (1.0 + (0.5 * IntToFloat(nAccelUpgrade)));
		float fSpeed = 0.0;
		float fMinSpeed;
		float fMaxSpeed;
		float fAcceleration;
		AurPostString(("Mine - New Gear: " + IntToString(nNewGear)), 0, 17, 5.0);
		switch (nNewGear) {
			default:
			case 1:
				fSpeed = 35.0;
				fMinSpeed = (fSpeed1 * fSpeedScale);
				fMaxSpeed = (fSpeed2 + 10.0);
				fAcceleration = (fAccel1 * fAccelScale);
				break;
			case 2:
				fSpeed = 60.0;
				fMinSpeed = (fSpeed2 * fSpeedScale);
				fMaxSpeed = (fSpeed3 + 10.0);
				fAcceleration = (fAccel2 * fAccelScale);
				break;
			case 3:
				fSpeed = 100.0;
				fMinSpeed = (fSpeed3 * fSpeedScale);
				fMaxSpeed = (fSpeed4 + 5.0);
				fAcceleration = (fAccel3 * fAccelScale);
				break;
			case 4:
				fSpeed = 150.0;
				fMinSpeed = (fSpeed4 * fSpeedScale);
				fMaxSpeed = (fSpeed5 + 5.0);
				fAcceleration = (fAccel4 * fAccelScale);
				break;
		}
		SWMG_SetPlayerSpeed(fSpeed);
		SWMG_SetPlayerMinSpeed(fMinSpeed);
		SWMG_SetPlayerMaxSpeed(fMaxSpeed);
		SWMG_SetPlayerAccelerationPerSecond(fAcceleration);
		oSound = GetObjectByTag(("Engine0" + IntToString(nNewGear)), 0);
		SoundObjectPlay(oSound);
		SWMG_PlayAnimation(oSwoop, ("cDistL" + IntToString(nNewGear)), 0, 0, 0);
		SWMG_PlayAnimation(oSwoop, "damage", 0, 0, 1);
		SWMG_PlayAnimation(oSwoop, (("gear" + IntToString(nNewGear)) + "l"), 1, 0, 1);
		int nHitPoints = SWMG_GetHitPoints(oSwoop);
		int nRemainingHP = (nHitPoints - nDamage);
		if ((nRemainingHP < 0)) {
			nRemainingHP = 0;
		}
		SetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD, FloatToInt(((100.0 * nRemainingHP) / SWMG_GetMaxHitPoints(oSwoop))));
		SWMG_SetFollowerHitPoints(oSwoop, nRemainingHP);
		SWMG_SetPlayerInvincibility(1.0);
		SWMG_StartInvulnerability(oSwoop);
	}
	return 0;
}

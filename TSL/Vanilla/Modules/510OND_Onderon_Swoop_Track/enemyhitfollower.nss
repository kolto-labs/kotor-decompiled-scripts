#include "k_inc_gensupport"

int StartingConditional() {
	int nUnusedCounter;
	object oPlayer;
	object oObstacle;
	vector vObstaclePosition;
	vector vPlayerPosition;
	vector vDirection;
	float fImpactSpeed = 0.0;
	float fUnusedSpeed = 0.0;
	int bHeadOn = FALSE;
	vector vForce;
	int nImpactDamage = 50;
	int nUpgrade = 0;
	nUpgrade = SWMG_GetSwoopUpgrade(0);
	float fUpgradeMultiplier = 1.0 + IntToFloat(nUpgrade) * 0.200000002980232;
	oPlayer = SWMG_GetPlayer();
	fImpactSpeed = SWMG_GetPlayerSpeed();
	oObstacle = SWMG_GetLastObstacleHit();
	vObstaclePosition = SWMG_GetPosition(oObstacle);
	vPlayerPosition = SWMG_GetPosition(oPlayer);
	vDirection = vObstaclePosition - vPlayerPosition;
	vDirection = VectorNormalize(vDirection);
	fImpactSpeed = 0.350000023841858 * fImpactSpeed;
	if (fImpactSpeed < 10.0) {
		fImpactSpeed = 10.0;
	} else if (fImpactSpeed > 50.0) {
		fImpactSpeed = 50.0;
	}
	vForce.x = (0.0 - vDirection.x) * fImpactSpeed;
	vForce.y = vDirection.y * fImpactSpeed;
	fImpactSpeed = 0.0 - fImpactSpeed;
	if (vDirection.x < 0.0) {
		vDirection.x = 0.0 - vDirection.x;
	}
	if (vDirection.x > vDirection.y) {
		bHeadOn = FALSE;
	} else {
		bHeadOn = TRUE;
	}
	if (bHeadOn == 1) {
		SWMG_SetPlayerSpeed(fImpactSpeed);
		SWMG_SetPlayerMinSpeed(fImpactSpeed);
		SWMG_SetPlayerAccelerationPerSecond(0.0);
		SWMG_SetLateralAccelerationPerSecond(300.0);
		SetGlobalNumber("MIN_RACE_GEAR", 0);
		int nHitPoints = SWMG_GetHitPoints(oPlayer);
		object oSound = GetObjectByTag("Damage", 0);
		SoundObjectPlay(oSound);
		int nGear = GetGlobalNumber("MIN_RACE_GEAR");
		oSound = GetObjectByTag("Engine0" + IntToString(nGear), 0);
		SoundObjectFadeAndStop(oSound, 0.5);
		SWMG_PlayAnimation(OBJECT_SELF, "gear0", 1, 0, 1);
		oSound = GetObjectByTag("Idle", 0);
		SoundObjectPlay(oSound);
		SWMG_PlayAnimation(oPlayer, "damage", 0, 0, 1);
		int nRemainingHP = nHitPoints - nImpactDamage;
		if (nRemainingHP < 0) {
			nRemainingHP = 0;
		}
		SetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD, FloatToInt(100.0 * nRemainingHP / SWMG_GetMaxHitPoints(oPlayer)));
		SWMG_SetFollowerHitPoints(oPlayer, nRemainingHP);
	}
	else {
		SWMG_PlayerApplyForce(vForce);
		object oSound = GetObjectByTag("Damage", 0);
		SoundObjectPlay(oSound);
		SWMG_PlayAnimation(oPlayer, "damage", 0, 0, 1);
		int nHitPoints = SWMG_GetHitPoints(oPlayer);
		int nGlancingDamage = nImpactDamage / 2;
		int nRemainingHP = nHitPoints - nGlancingDamage;
		if (nRemainingHP < 0) {
			nRemainingHP = 0;
		}
		SetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD, FloatToInt(100.0 * nRemainingHP / SWMG_GetMaxHitPoints(oPlayer)));
		SWMG_SetFollowerHitPoints(oPlayer, nRemainingHP);
	}
	return 0;
	// The retail bytecode retains this recovery code after the return.
	vector vPlayer = SWMG_GetPosition(oPlayer);
	if (vPlayer.y > 6000.0) {
		return 0;
	}
	float fFollowerRadius = SWMG_GetSphereRadius(OBJECT_SELF) * 1.1;
	float fPlayerRadius = SWMG_GetSphereRadius(oPlayer);
	float fSeparation = fFollowerRadius + fPlayerRadius;
	vector vFollower = SWMG_GetPosition(OBJECT_SELF);
	vector vEscapeDirection = vPlayer - vFollower;
	vEscapeDirection = VectorNormalize(vEscapeDirection);
	vector vOffset = Vector(vEscapeDirection.x * fSeparation, vEscapeDirection.y * fSeparation, vEscapeDirection.z * fSeparation);
	vector vDestination = vFollower + vOffset;
	vector vTrack = SWMG_GetTrackPosition(oPlayer);
	vector vTrackOffset = vDestination - vTrack;
	SWMG_SetFollowerPosition(vDestination);
	return 0;
}

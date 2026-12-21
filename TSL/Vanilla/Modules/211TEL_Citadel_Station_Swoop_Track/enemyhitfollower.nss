#include "k_inc_gensupport"

int StartingConditional() {
	int nUnusedCounter;
	object oPlayer;
	float fImpactSpeed = 0.0;
	float fUnusedSpeed = 0.0;
	int nImpactDamage = 50;
	int nGear = GetGlobalNumber("MIN_RACE_GEAR");
	if (nGear < 0) {
		return 0;
	}
	oPlayer = SWMG_GetPlayer();
	fImpactSpeed = SWMG_GetPlayerSpeed();
	fImpactSpeed = 0.35000002 * fImpactSpeed;
	if (fImpactSpeed < 10.0) {
		fImpactSpeed = 10.0;
	} else if (fImpactSpeed > 50.0) {
		fImpactSpeed = 50.0;
	}
	fImpactSpeed = 0.0 - fImpactSpeed;
	if (SWMG_GetIsInvulnerable(oPlayer) == 0) {
		SWMG_SetPlayerSpeed(fImpactSpeed);
		SWMG_SetPlayerMinSpeed(fImpactSpeed);
		SWMG_SetPlayerAccelerationPerSecond(0.0);
		SWMG_SetLateralAccelerationPerSecond(300.0);
		SWMG_PlayAnimation(OBJECT_SELF, "", 0, 0, 0);
		object oDamage = GetObjectByTag("Damage", 0);
		SoundObjectPlay(oDamage);
		int nCurrentGear = GetGlobalNumber("MIN_RACE_GEAR");
		oDamage = GetObjectByTag("Engine0" + IntToString(nCurrentGear), 0);
		SoundObjectFadeAndStop(oDamage, 0.5);
		SetGlobalNumber("MIN_RACE_GEAR", 0);
		SWMG_PlayAnimation(OBJECT_SELF, "gear0", 1, 0, 1);
		oDamage = GetObjectByTag("Idle", 0);
		SoundObjectPlay(oDamage);
		SWMG_PlayAnimation(oPlayer, "damage", 0, 0, 1);
		int nHitPoints = SWMG_GetHitPoints(oPlayer);
		int nRemainingHP = nHitPoints - nImpactDamage;
		if (nRemainingHP < 0) {
			nRemainingHP = 0;
		}
		SetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD, FloatToInt(100.0 * nRemainingHP / SWMG_GetMaxHitPoints(oPlayer)));
		SWMG_SetFollowerHitPoints(oPlayer, nRemainingHP);
	}
	SWMG_StartInvulnerability(oPlayer);
	return 0;

	// The retail compiler emits this recovery code after the early return.
	vector vPlayer = SWMG_GetPosition(oPlayer);
	if (vPlayer.y > 6000.0) {
		return 0;
	}
	float fFollowerRadius = SWMG_GetSphereRadius(OBJECT_SELF) * 1.1;
	float fPlayerRadius = SWMG_GetSphereRadius(oPlayer);
	float fSeparation = fFollowerRadius + fPlayerRadius;
	vector vFollower = SWMG_GetPosition(OBJECT_SELF);
	vector vDirection = vPlayer - vFollower;
	vDirection = VectorNormalize(vDirection);
	vector vOffset = Vector(vDirection.x * fSeparation, vDirection.y * fSeparation, vDirection.z * fSeparation);
	vector vDestination = vFollower + vOffset;
	vector vTrack = SWMG_GetTrackPosition(oPlayer);
	vector vTrackOffset = vDestination - vTrack;
	SWMG_SetFollowerPosition(vDestination);
	return 0;
}

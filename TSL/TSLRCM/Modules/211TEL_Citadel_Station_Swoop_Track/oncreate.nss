#include "k_inc_gensupport"

int StartingConditional() {
	SetGlobalNumber("MIN_RACE_GEAR", (-5));
	SetGlobalNumber("MIN_RACE_LAP", 0);
	object oWind = GetObjectByTag("Wind", 0);
	SoundObjectPlay(oWind);
	SWMG_SetLateralAccelerationPerSecond(0.0);
	SWMG_SetPlayerSpeed(0.0);
	SWMG_PlayAnimation(OBJECT_SELF, "camshake1", 1, 0, 1);
	SWMG_PlayAnimation(OBJECT_SELF, "gear0", 1, 0, 0);
	SetLocalNumber(GetObjectByTag("racedialog", 0), SW_NUMBER_HEALERAI_THRESHOLD, 100);
	SetLocalNumber(GetObjectByTag("racedialog", 0), 12, 0);
	return 0;
}

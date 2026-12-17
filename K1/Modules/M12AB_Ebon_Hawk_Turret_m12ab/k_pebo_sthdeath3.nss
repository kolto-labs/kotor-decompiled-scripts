#include "k_inc_debug"
#include "k_inc_stunt"

void main() {
	SWMG_OnDeath();
	SWMG_PlayAnimation(SWMG_GetPlayer(), "SithLoop03d", 1, 0, 1);
	int int1 = (GetGlobalNumber("ebo_num_fighters") - 1);
	SetGlobalNumber("ebo_num_fighters", int1);
	if ((int1 <= 0)) {
		SetGlobalBoolean("ebo_turret_done", 1);
		Db_PostString("Last Death", 5, 13, 1.0);
		DelayCommand(2.0, ST_PlayPostTurret());
	}
}

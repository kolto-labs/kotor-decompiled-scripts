#include "k_inc_debug"
#include "k_inc_stunt"

void main() {
	int nBool = GetGlobalBoolean("ebo_turret_done");
	AurPostString("Heartbeat", 5, 11, 1.0);
	if (nBool) {
		Db_PostString("DelayCommand", 5, 12, 60.0);
		DelayCommand(1.0, ST_PlayPostTurret());
		DisableVideoEffect();
		nBool = 0;
		SetGlobalNumber("ebo_num_fighters", 0);
		SetGlobalBoolean("ebo_turret_done", 0);
	}
}

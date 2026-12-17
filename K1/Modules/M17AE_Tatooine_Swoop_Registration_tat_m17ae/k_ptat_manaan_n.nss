#include "k_inc_tat_old"

int StartingConditional() {
	if (((GetGlobalNumber("man_ManaanRaceState") == 0) && (GetGlobalBoolean("man_PlayerLostLast") == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}

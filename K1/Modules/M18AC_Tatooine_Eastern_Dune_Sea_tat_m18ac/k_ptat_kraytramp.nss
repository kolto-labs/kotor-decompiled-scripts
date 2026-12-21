#include "k_inc_tat"

int StartingConditional() {
	if ((((GetBanthaLuredLocal() == 1) && (GetKraytDeadGlobal() == 0)) && (GetDragonSpawnLocal() == 1))) {
		return 1;
	}
	else {
		return 0;
	}
}

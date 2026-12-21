#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("man_ManaanRaceState") == 3) && (GetFazzaSaidSwoopLocal() == 0))) {
		SetFazzaSaidSwoopLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

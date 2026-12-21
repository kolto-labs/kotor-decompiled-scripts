#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("man_ManaanRaceState") == 3) && (GetTwoSaidSwoopLocal() == 0))) {
		SetTwoSaidSwoopLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

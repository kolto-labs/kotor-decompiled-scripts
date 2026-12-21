#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("man_ManaanRaceState") == 3) && (GetJunixSaidSwoopLocal() == 0))) {
		SetJunixSaidSwoopLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

#include "k_inc_kas"

int StartingConditional() {
	if (((GetGlobalNumber("man_ManaanRaceState") == 3) && (GetEliSaidSwoopLocal() == 0))) {
		SetEliSaidSwoopLocal(1, OBJECT_SELF);
		return 1;
	}
	else {
		return 0;
	}
}

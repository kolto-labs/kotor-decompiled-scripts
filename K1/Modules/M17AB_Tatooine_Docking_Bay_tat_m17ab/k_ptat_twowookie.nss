#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalBoolean("kas_ChuundarDead") == 1) && (GetTwoSaidWookieeLocal() == 0))) {
		SetTwoSaidWookieeLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

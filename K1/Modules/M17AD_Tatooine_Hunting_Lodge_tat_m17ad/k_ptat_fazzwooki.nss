#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalBoolean("kas_ChuundarDead") == 1) && (GetFazzaSaidWookieeLocal() == 0))) {
		SetFazzaSaidWookieeLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

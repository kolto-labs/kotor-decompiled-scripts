#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalBoolean("kas_ChuundarDead") == 1) && (GetJunixSaidWookieeLocal() == 0))) {
		SetJunixSaidWookieeLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

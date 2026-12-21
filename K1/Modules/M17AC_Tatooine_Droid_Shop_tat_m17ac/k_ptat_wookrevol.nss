#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalBoolean("kas_ChuundarDead") == 1) && (GetYukaSaidWookieesRevoltedGlobal() == 0))) {
		SetYukaSaidWookieesRevoltedGlobal(1);
		return 1;
	}
	else {
		return 0;
	}
 }

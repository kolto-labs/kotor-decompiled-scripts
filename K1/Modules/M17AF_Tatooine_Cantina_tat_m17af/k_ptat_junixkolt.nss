#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("MAN_PLANET_PLOT") == 4) && (GetJunixSaidKoltoLocal() == 0))) {
		SetJunixSaidKoltoLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

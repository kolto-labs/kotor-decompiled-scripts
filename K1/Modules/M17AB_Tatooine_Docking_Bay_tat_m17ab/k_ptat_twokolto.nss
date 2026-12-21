#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("MAN_PLANET_PLOT") == 4) && (GetTwoSaidKoltoLocal() == 0))) {
		SetTwoSaidKoltoLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

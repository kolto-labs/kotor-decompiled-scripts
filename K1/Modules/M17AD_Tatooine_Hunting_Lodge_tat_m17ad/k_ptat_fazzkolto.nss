#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("MAN_PLANET_PLOT") == 4) && (GetFazzaSaidKoltoLocal() == 0))) {
		SetFazzaSaidKoltoLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

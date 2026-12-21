#include "k_inc_tat"

int StartingConditional() {
	if (((GetGlobalNumber("MAN_PLANET_PLOT") == 4) && (GetGreetaSaidKoltoLocal() == 0))) {
		SetGreetaSaidKoltoLocal(1);
		return 1;
	}
	else {
		return 0;
	}
}

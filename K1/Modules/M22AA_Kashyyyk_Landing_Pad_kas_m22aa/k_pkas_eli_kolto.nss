#include "k_inc_kas"

int StartingConditional() {
	if (((GetGlobalNumber("MAN_PLANET_PLOT") == 4) && (GetEliSaidKoltoLocal() == 0))) {
		SetEliSaidKoltoLocal(1, OBJECT_SELF);
		return 1;
	}
	else {
		return 0;
	}
}

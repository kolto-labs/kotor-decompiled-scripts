#include "k_inc_tat_old"

int StartingConditional() {
	if (((GetCelisNicoInfoLocal() == 1) && (GetNicoHappyLocal() == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}

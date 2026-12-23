#include "k_inc_kas"

int StartingConditional() {
	if ((GetPlayerToldOfPoachersGlobal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}

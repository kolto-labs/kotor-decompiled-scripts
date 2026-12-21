#include "k_inc_kas"

int StartingConditional() {
	if ((GetJaarakConfessedGlobal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}

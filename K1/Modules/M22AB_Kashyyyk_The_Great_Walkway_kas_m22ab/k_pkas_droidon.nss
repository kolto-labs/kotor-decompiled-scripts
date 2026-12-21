#include "k_inc_kas"

int StartingConditional() {
	if ((GetDroidShutdownLocal() == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}

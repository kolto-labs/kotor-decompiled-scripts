#include "k_inc_kas"

int StartingConditional() {
	if ((GetEmitterShutdown() == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}

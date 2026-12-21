#include "k_inc_kas"

int StartingConditional() {
	if ((GetPlayerAskedAboutSlavesLocal(OBJECT_SELF) == 1)) {
		return 1;
	}
	return 0;
}

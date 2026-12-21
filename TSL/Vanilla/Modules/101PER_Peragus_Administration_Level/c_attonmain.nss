#include "k_inc_utility"

int StartingConditional() {
	if ((GetLocalBoolean(OBJECT_SELF, 31) && GetLocalBoolean(OBJECT_SELF, 32))) {
		return 1;
	}
	return 0;
}

#include "k_inc_utility"

int StartingConditional() {
	if ((!GetLocalBoolean(OBJECT_SELF, 31))) {
		return 1;
	}
	return 0;
}

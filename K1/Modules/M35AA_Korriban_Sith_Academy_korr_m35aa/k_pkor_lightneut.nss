#include "k_inc_utility"

int StartingConditional() {
	int int1;
	if (IsLight() || IsNeutral()) {
		int1 = 1;
	}
	else {
		int1 = 0;
	}
	return int1;
}

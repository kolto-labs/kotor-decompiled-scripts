#include "k_inc_kor39"

int StartingConditional() {
	int int1 = GetLeftPillar();
	int int3 = GetMiddlePillar();
	if (int3 != 0) {
		return 1;
	}
	return 0;
}

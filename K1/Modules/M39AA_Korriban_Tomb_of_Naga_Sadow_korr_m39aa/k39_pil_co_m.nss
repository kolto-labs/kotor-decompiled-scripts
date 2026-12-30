#include "k_inc_kor39"

int StartingConditional() {
	int int1;
	int int2 = GetMiddlePillar();
	if ((int2 != 13) && (int2 != 0)) {
		int1 = 1;
	}
	else {
		int1 = 0;
	}
	return int1;
}

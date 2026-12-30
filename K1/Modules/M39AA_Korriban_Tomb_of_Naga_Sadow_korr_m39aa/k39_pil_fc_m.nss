#include "k_inc_kor39"

int StartingConditional() {
	int int1;
	int int2 = GetMiddlePillar();
	if ((((int2 == 1) || (int2 == 8)) || (int2 == 14)) || (int2 == 21)) {
		int1 = 1;
	}
	else {
		int1 = 0;
	}
	return int1;
}

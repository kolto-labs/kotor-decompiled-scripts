#include "k_inc_kor39"

int StartingConditional() {
	int int1 = GetRightPillar();
	int int3 = GetMiddlePillar();
	if (int1 > 999) {
		int1 = 1000;
	}
	else {
		if (int1 > 99) {
			int1 = 100;
		}
		else {
			if (int1 > 9) {
				int1 = 10;
			}
			else {
				int1 = 1;
			}
		}
	}
	if (int1 < int3) {
		return 1;
	}
	return 0;
}

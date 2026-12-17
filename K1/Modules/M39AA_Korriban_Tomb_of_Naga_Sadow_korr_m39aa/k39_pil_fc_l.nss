#include "k_inc_kor39"

int StartingConditional() {
	int bResult;
	int nLeftPillar = GetLeftPillar();
	if (((((nLeftPillar == 1) || (nLeftPillar == 8)) || (nLeftPillar == 14)) || (nLeftPillar == 21))) {
		bResult = 1;
	}
	else {
		bResult = 0;
	}
	return bResult;
}

#include "k_inc_kor39"

int StartingConditional() {
	int bResult;
	int nRightPillar = GetRightPillar();
	if (((((nRightPillar == 1) || (nRightPillar == 8)) || (nRightPillar == 14)) || (nRightPillar == 21))) {
		bResult = 1;
	}
	else {
		bResult = 0;
	}
	return bResult;
}

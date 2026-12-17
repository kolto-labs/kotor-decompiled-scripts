#include "k_inc_kor39"

int StartingConditional() {
	int bResult;
	int nRightPillar = GetRightPillar();
	if (((nRightPillar != 13) && (nRightPillar != 0))) {
		bResult = 1;
	}
	else {
		bResult = 0;
	}
	return bResult;
}

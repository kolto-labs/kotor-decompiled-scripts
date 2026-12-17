#include "k_inc_kor39"

int StartingConditional() {
	int bResult;
	int nLeftPillar = GetLeftPillar();
	if (((nLeftPillar != 13) && (nLeftPillar != 0))) {
		bResult = 1;
	}
	else {
		bResult = 0;
	}
	return bResult;
}

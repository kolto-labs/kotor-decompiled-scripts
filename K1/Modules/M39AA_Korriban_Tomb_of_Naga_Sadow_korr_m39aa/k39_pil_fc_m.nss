#include "k_inc_kor39"

int StartingConditional() {
	int bResult;
	int nMiddlePillar = GetMiddlePillar();
	if (((((nMiddlePillar == 1) || (nMiddlePillar == 8)) || (nMiddlePillar == 14)) || (nMiddlePillar == 21))) {
		bResult = 1;
	}
	else {
		bResult = 0;
	}
	return bResult;
}

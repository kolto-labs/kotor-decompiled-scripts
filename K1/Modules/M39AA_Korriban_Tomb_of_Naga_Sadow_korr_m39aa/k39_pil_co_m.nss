#include "k_inc_kor39"

int StartingConditional() {
	int bResult;
	int nMiddlePillar = GetMiddlePillar();
	if (((nMiddlePillar != 13) && (nMiddlePillar != 0))) {
		bResult = 1;
	}
	else {
		bResult = 0;
	}
	return bResult;
}

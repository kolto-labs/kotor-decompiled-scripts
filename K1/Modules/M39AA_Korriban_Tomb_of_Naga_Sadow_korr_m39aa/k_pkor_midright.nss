#include "k_inc_kor39"

int StartingConditional() {
	int nMiddlePillar = GetMiddlePillar();
	int nRightPillar = GetRightPillar();
	if ((nMiddlePillar > 999)) {
		nMiddlePillar = 1000;
	}
	else {
		if ((nMiddlePillar > 99)) {
			nMiddlePillar = 100;
		}
		else {
			if ((nMiddlePillar > 9)) {
				nMiddlePillar = 10;
			}
			else {
				nMiddlePillar = 1;
			}
		}
	}
	if ((nMiddlePillar < nRightPillar)) {
		return 1;
	}
	return 0;
}

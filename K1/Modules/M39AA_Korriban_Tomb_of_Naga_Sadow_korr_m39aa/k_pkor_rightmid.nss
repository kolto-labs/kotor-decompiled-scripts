#include "k_inc_kor39"

int StartingConditional() {
	int nRightPillar = GetRightPillar();
	int nMiddlePillar = GetMiddlePillar();
	if ((nRightPillar > 999)) {
		nRightPillar = 1000;
	}
	else {
		if ((nRightPillar > 99)) {
			nRightPillar = 100;
		}
		else {
			if ((nRightPillar > 9)) {
				nRightPillar = 10;
			}
			else {
				nRightPillar = 1;
			}
		}
	}
	if ((nRightPillar < nMiddlePillar)) {
		return 1;
	}
	return 0;
}

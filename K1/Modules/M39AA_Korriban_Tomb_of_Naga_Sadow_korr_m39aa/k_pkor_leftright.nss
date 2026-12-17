#include "k_inc_kor39"

int StartingConditional() {
	int nLeftPillar = GetLeftPillar();
	int nRightPillar = GetRightPillar();
	if ((nLeftPillar > 999)) {
		nLeftPillar = 1000;
	}
	else {
		if ((nLeftPillar > 99)) {
			nLeftPillar = 100;
		}
		else {
			if ((nLeftPillar > 9)) {
				nLeftPillar = 10;
			}
			else {
				nLeftPillar = 1;
			}
		}
	}
	if ((nLeftPillar < nRightPillar)) {
		return 1;
	}
	return 0;
}

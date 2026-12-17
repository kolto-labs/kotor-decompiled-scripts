#include "k_inc_kor39"

void main() {
	int nTransfer;
	int nRightPillar = GetRightPillar();
	int nMiddlePillar = GetMiddlePillar();
	if ((nRightPillar > 999)) {
		nTransfer = 1000;
	}
	else {
		if ((nRightPillar > 99)) {
			nTransfer = 100;
		}
		else {
			if ((nRightPillar > 9)) {
				nTransfer = 10;
			}
			else {
				nTransfer = 1;
			}
		}
	}
	SetRightPillar((nRightPillar - nTransfer));
	SetMiddlePillar((nMiddlePillar + nTransfer));
}

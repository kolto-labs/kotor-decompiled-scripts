#include "k_inc_kor39"

void main() {
	int nTransfer;
	int nLeftPillar = GetLeftPillar();
	int nMiddlePillar = GetMiddlePillar();
	if ((nLeftPillar > 999)) {
		nTransfer = 1000;
	}
	else {
		if ((nLeftPillar > 99)) {
			nTransfer = 100;
		}
		else {
			if ((nLeftPillar > 9)) {
				nTransfer = 10;
			}
			else {
				nTransfer = 1;
			}
		}
	}
	SetLeftPillar((nLeftPillar - nTransfer));
	SetMiddlePillar((nMiddlePillar + nTransfer));
}

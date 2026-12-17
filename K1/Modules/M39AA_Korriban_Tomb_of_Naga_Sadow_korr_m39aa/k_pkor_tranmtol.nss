#include "k_inc_kor39"

void main() {
	int nTransfer;
	int nMiddlePillar = GetMiddlePillar();
	int nLeftPillar = GetLeftPillar();
	if ((nMiddlePillar > 999)) {
		nTransfer = 1000;
	}
	else {
		if ((nMiddlePillar > 99)) {
			nTransfer = 100;
		}
		else {
			if ((nMiddlePillar > 9)) {
				nTransfer = 10;
			}
			else {
				nTransfer = 1;
			}
		}
	}
	SetMiddlePillar((nMiddlePillar - nTransfer));
	SetLeftPillar((nLeftPillar + nTransfer));
}

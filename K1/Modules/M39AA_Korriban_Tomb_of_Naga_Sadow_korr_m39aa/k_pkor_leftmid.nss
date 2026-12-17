#include "k_inc_kor39"

int StartingConditional() {
	int nLeftPillar = GetLeftPillar();
	int nMiddlePillar = GetMiddlePillar();
	if ((nMiddlePillar != 0)) {
		return 1;
	}
	return 0;
}

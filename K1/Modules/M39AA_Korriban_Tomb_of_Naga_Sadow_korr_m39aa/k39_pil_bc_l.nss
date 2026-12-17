#include "k_inc_kor39"

int StartingConditional() {
	int nLeftPillar = GetLeftPillar();
	if ((nLeftPillar != 0)) {
		return 1;
	}
	return 0;
}

#include "k_inc_utility"

int StartingConditional() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign <= 30))) {
		return 1;
	}
	else {
		return 0;
	}
}

#include "k_inc_utility"
#include "k_inc_kor33"

int StartingConditional() {
	int nFreightRoll = GetFreightRandomGlobal();
	if (((nFreightRoll != 3) && (d100(1) > 50))) {
		SetFreightRandomGlobal(3);
		return 1;
	}
	return 0;
}

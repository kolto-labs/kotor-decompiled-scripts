#include "k_inc_utility"
#include "k_inc_kor33"

int StartingConditional() {
	int nFreightRoll = GetFreightRandomGlobal();
	if (((nFreightRoll != 1) && (d100(1) > 50))) {
		SetFreightRandomGlobal(1);
		return 1;
	}
	return 0;
}

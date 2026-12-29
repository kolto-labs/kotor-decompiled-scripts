#include "k_inc_utility"

void main() {
	int nBool = GetGlobalBoolean("K_KOR_SWOOP_POINT_02");
	object oPC = GetFirstPC();
	if (GetEnteringObject() == oPC) {
		if (nBool == 0) {
			SetGlobalBoolean("K_KOR_SWOOP_POINT_02", 1);
		}
	}
}

#include "k_inc_utility"

void main() {
	int int1 = GetGlobalBoolean("K_KOR_SWOOP_POINT_03");
	object oPC = GetFirstPC();
	if ((GetEnteringObject() == oPC)) {
		if ((int1 == 0)) {
			SetGlobalBoolean("K_KOR_SWOOP_POINT_03", 1);
		}
	}
}

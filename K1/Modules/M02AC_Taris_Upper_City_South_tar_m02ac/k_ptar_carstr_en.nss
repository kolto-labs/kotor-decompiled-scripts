#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((UT_IsObjectPC(oEntering) && (GetGlobalNumber("tar_carth") == 0))) {
		TalkToPC(GetObjectByTag("Carth", 0));
	}
}

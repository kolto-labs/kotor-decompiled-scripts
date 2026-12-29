#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		object oNearest = GetNearestCreature(3, 1, GetFirstPC(), 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
		if (((!GetIsObjectValid(oNearest)) || (GetDistanceBetween(GetFirstPC(), oNearest) > 30.0))) {
			StartNewModule("ebo_m41aa", "K_EBN_RAMP_ENTRANCE", "", "", "", "", "", "");
		}
		else {
			BarkString(OBJECT_INVALID, 42402);
		}
	}
}

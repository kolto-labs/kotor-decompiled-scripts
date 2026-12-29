#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		UT_RunCombatEncounter("sta45a_assaul002", "STA_DROID3_WP", 1, 1.5, 1);
		UT_RunCombatEncounter("sta45a_assaul002", "STA_DROID4_WP", 1, 1.5, 1);
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}

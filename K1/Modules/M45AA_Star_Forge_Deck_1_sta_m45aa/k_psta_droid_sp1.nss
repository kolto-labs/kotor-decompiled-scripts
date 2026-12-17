#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	if ((GetIsObjectValid(oEntering) && (oEntering == oPC))) {
		UT_RunCombatEncounter("sta45a_assaul002", "STA_DROID1_WP", 1, 1.5, 1);
		UT_RunCombatEncounter("sta45a_assaul002", "STA_DROID2_WP", 1, 1.5, 1);
		DelayCommand(0.1, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	}
}

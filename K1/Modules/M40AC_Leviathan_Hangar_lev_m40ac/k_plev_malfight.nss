#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oDarthMalak400 = GetObjectByTag("DarthMalak400", 0);
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
		ChangeToStandardFaction(oDarthMalak400, 1);
		DelayCommand(2.0, AssignCommand(oDarthMalak400, GN_DetermineCombatRound(OBJECT_INVALID)));
	}
}

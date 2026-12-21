#include "k_inc_dan_early"

int StartFightOnce();

int StartFightOnce() {
	int int1;
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) {
		int1 = 1;
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	}
	return int1;
}

void main() {
	object oDan14_juhani = GetObjectByTag("dan14_juhani", 0);
	object oEntering = GetEnteringObject();
	if ((IsObjectPartyMember(oEntering) && StartFightOnce())) {
		AwardStealthXP(GetFirstPC());
		ChangeToStandardFaction(oDan14_juhani, 1);
		AssignCommand(oDan14_juhani, ClearAllActions());
		AssignCommand(oDan14_juhani, GN_DetermineCombatRound(OBJECT_INVALID));
	}
}

#include "k_inc_utility"
#include "k_inc_generic_v1"
#include "k_inc_debug"

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oPC = GetFirstPC();
	if (oPC == OBJECT_INVALID) {
		Db_PostString("BAD PC", 5, 5, 5.0);
	}
	sub2(GetObjectByTag("bountyhunt022", 0));
	sub2(GetObjectByTag("bountyhunt023", 0));
	sub2(GetObjectByTag("bulliedmerc021", 0));
	ChangeToStandardFaction(GetObjectByTag("bountyhunt022", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("bountyhunt023", 0), 1);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("bountyhunt022", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
	DelayCommand(1.0, AssignCommand(GetObjectByTag("bountyhunt023", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
}

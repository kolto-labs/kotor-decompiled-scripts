#include "k_inc_utility"
#include "k_inc_generic_v1"

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05, intParam1);
	}
	return;
}

void main() {
	object oKas23_freyyr_01 = GetObjectByTag("kas23_freyyr_01", 0);
	object oKas23_czerkaloy = GetObjectByTag("kas23_czerkaloy", 0);
	object object5 = GetObjectByTag("kas23_czerkaloy", 1);
	object oTarget2 = GetObjectByTag("kas23_czerkaloy", 2);
	object oTarget3 = GetObjectByTag("kas23_czerkaloy", 3);
	object oKas23_wookguard2 = GetObjectByTag("kas23_wookguard2", 0);
	object oTarget4 = GetObjectByTag("kas23_wookguard2", 1);
	sub1(1);
	SetPlotFlag(OBJECT_SELF, 1);
	ChangeToStandardFaction(oKas23_freyyr_01, 1);
	ChangeToStandardFaction(OBJECT_SELF, 2);
	ChangeToStandardFaction(oKas23_czerkaloy, 2);
	ChangeToStandardFaction(object5, 2);
	ChangeToStandardFaction(oTarget2, 2);
	ChangeToStandardFaction(oTarget3, 2);
	ChangeToStandardFaction(oKas23_wookguard2, 1);
	ChangeToStandardFaction(oTarget4, 1);
	AssignCommand(oKas23_freyyr_01, GN_DetermineCombatRound(OBJECT_INVALID));
	GN_DetermineCombatRound(OBJECT_INVALID);
}

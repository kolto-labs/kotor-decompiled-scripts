#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oKas22_kinrath_10 = GetObjectByTag("kas22_kinrath_10", 0);
	object oKas22_kinrath_11 = GetObjectByTag("kas22_kinrath_11", 0);
	object oKas22_kinrath_12 = GetObjectByTag("kas22_kinrath_12", 0);
	object oKas22_kinrath_13 = GetObjectByTag("kas22_kinrath_13", 0);
	SetPlotFlag(oKas22_kinrath_10, 0);
	SetPlotFlag(oKas22_kinrath_11, 0);
	SetPlotFlag(oKas22_kinrath_12, 0);
	SetPlotFlag(oKas22_kinrath_13, 0);
	ChangeToStandardFaction(oKas22_kinrath_10, 1);
	ChangeToStandardFaction(oKas22_kinrath_11, 1);
	ChangeToStandardFaction(oKas22_kinrath_12, 1);
	ChangeToStandardFaction(oKas22_kinrath_13, 1);
	AssignCommand(oKas22_kinrath_10, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oKas22_kinrath_11, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oKas22_kinrath_12, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oKas22_kinrath_13, GN_DetermineCombatRound(OBJECT_INVALID));
}

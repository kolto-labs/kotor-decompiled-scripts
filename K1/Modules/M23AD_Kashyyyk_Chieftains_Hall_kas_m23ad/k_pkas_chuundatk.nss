#include "k_inc_utility"
#include "k_inc_generic"

void sub80(string stringParam1, int intParam2, int intParam3, float floatParam4);
void sub76(string stringParam1);
void sub4(string stringParam1);
void sub1(int intParam1);

void sub80(string stringParam1, int intParam2, int intParam3, float floatParam4) {
}

void sub76(string stringParam1) {
	if (!ShipBuild()) {
		PrintString(stringParam1);
	}
}

void sub4(string stringParam1) {
	if (!ShipBuild()) {
		PrintString(stringParam1);
	}
}

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05, intParam1);
	}
	return;
}

void main() {
	object oKas23_freyyr_01 = GetObjectByTag("kas23_freyyr_01", 0);
	object oKas23_czerkaloy = GetObjectByTag("kas23_czerkaloy", 0);
	object oTarget = GetObjectByTag("kas23_czerkaloy", 1);
	object oTarget2 = GetObjectByTag("kas23_czerkaloy", 2);
	object oTarget3 = GetObjectByTag("kas23_czerkaloy", 3);
	object oKas23_wookguard = GetObjectByTag("kas23_wookguard", 0);
	object oTarget4 = GetObjectByTag("kas23_wookguard", 1);
	object oKas23_wookguard2 = GetObjectByTag("kas23_wookguard2", 0);
	object oTarget5 = GetObjectByTag("kas23_wookguard2", 1);
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	if (!GetIsObjectValid(oMember2)) {
		oMember2 = oNPC;
	}
	sub1(1);
	SetPlotFlag(oKas23_freyyr_01, 1);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	ChangeToStandardFaction(oKas23_czerkaloy, 1);
	ChangeToStandardFaction(oTarget, 1);
	ChangeToStandardFaction(oTarget2, 1);
	ChangeToStandardFaction(oTarget3, 1);
	ChangeToStandardFaction(oKas23_wookguard, 1);
	ChangeToStandardFaction(oTarget4, 1);
	ChangeToStandardFaction(oKas23_wookguard2, 1);
	ChangeToStandardFaction(oTarget5, 1);
	ChangeToStandardFaction(oKas23_freyyr_01, 2);
	AssignCommand(oKas23_czerkaloy, DelayCommand(1.0, GN_DetermineCombatRound(oNPC)));
	AssignCommand(oTarget, DelayCommand(1.0, GN_DetermineCombatRound(oMember)));
	AssignCommand(oTarget2, DelayCommand(1.0, GN_DetermineCombatRound(oMember2)));
	AssignCommand(oTarget3, DelayCommand(1.0, GN_DetermineCombatRound(oNPC)));
	AssignCommand(oKas23_wookguard, DelayCommand(1.0, GN_DetermineCombatRound(oNPC)));
	AssignCommand(oTarget4, DelayCommand(1.0, GN_DetermineCombatRound(oMember)));
	AssignCommand(oKas23_wookguard, DelayCommand(1.0, GN_DetermineCombatRound(oMember2)));
	AssignCommand(oTarget4, DelayCommand(1.0, GN_DetermineCombatRound(oNPC)));
	AssignCommand(oKas23_freyyr_01, DelayCommand(1.0, GN_DetermineCombatRound(OBJECT_INVALID)));
	DelayCommand(1.0, GN_DetermineCombatRound(OBJECT_INVALID));
}

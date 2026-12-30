#include "k_inc_generic_v1"
#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_trg_hostcut3 = GetObjectByTag("sta_trg_hostcut3", 0);
	if (((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && (!UT_GetPlotBooleanFlag(oSta_trg_hostcut3, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		object oK_sta_darkjedi1 = GetObjectByTag("k_sta_darkjedi1", 0);
		object oK_sta_darkjedi2 = GetObjectByTag("k_sta_darkjedi2", 0);
		object oK_sta_darkjedi3 = GetObjectByTag("k_sta_darkjedi3", 0);
		object oK_sta_lightjedi1 = GetObjectByTag("k_sta_lightjedi1", 0);
		object oK_sta_lightjedi2 = GetObjectByTag("k_sta_lightjedi2", 0);
		object oK_sta_lightjedi3 = GetObjectByTag("k_sta_lightjedi3", 0);
		ChangeToStandardFaction(oK_sta_darkjedi1, 4);
		ChangeToStandardFaction(oK_sta_darkjedi2, 4);
		ChangeToStandardFaction(oK_sta_darkjedi3, 4);
		SetNPCAIStyle(oK_sta_darkjedi1, 2);
		SetNPCAIStyle(oK_sta_darkjedi2, 2);
		SetNPCAIStyle(oK_sta_darkjedi3, 2);
		SetNPCAIStyle(oK_sta_lightjedi1, 2);
		SetNPCAIStyle(oK_sta_lightjedi2, 2);
		SetNPCAIStyle(oK_sta_lightjedi3, 2);
		DelayCommand(0.1, AssignCommand(oK_sta_darkjedi1, GN_DetermineCombatRound(oK_sta_lightjedi1)));
		DelayCommand(0.1, AssignCommand(oK_sta_lightjedi1, GN_DetermineCombatRound(oK_sta_darkjedi1)));
		DelayCommand(0.2, AssignCommand(oK_sta_darkjedi2, GN_DetermineCombatRound(oK_sta_lightjedi2)));
		DelayCommand(0.2, AssignCommand(oK_sta_lightjedi2, GN_DetermineCombatRound(oK_sta_darkjedi2)));
		DelayCommand(0.3, AssignCommand(oK_sta_darkjedi3, GN_DetermineCombatRound(oK_sta_lightjedi3)));
		DelayCommand(0.3, AssignCommand(oK_sta_lightjedi3, GN_DetermineCombatRound(oK_sta_darkjedi3)));
	}
}

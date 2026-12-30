#include "k_inc_tat_v1"

void main() {
	object oTat18_tuskamb_01 = GetObjectByTag("tat18_tuskamb_01", 0);
	object oTat18_tuskamb_02 = GetObjectByTag("tat18_tuskamb_02", 0);
	object oTat18_tuskamb_03 = GetObjectByTag("tat18_tuskamb_03", 0);
	object oTat18_tuskamb_04 = GetObjectByTag("tat18_tuskamb_04", 0);
	ChangeToStandardFaction(oTat18_tuskamb_01, 1);
	ChangeToStandardFaction(oTat18_tuskamb_02, 1);
	ChangeToStandardFaction(oTat18_tuskamb_03, 1);
	ChangeToStandardFaction(oTat18_tuskamb_04, 1);
	AssignCommand(oTat18_tuskamb_01, ClearAllActions());
	AssignCommand(oTat18_tuskamb_02, ClearAllActions());
	AssignCommand(oTat18_tuskamb_03, ClearAllActions());
	AssignCommand(oTat18_tuskamb_04, ClearAllActions());
	AssignCommand(oTat18_tuskamb_01, DelayCommand(1.0, GN_DetermineCombatRound()));
	AssignCommand(oTat18_tuskamb_02, DelayCommand(1.0, GN_DetermineCombatRound()));
	AssignCommand(oTat18_tuskamb_03, DelayCommand(1.0, GN_DetermineCombatRound()));
	AssignCommand(oTat18_tuskamb_04, DelayCommand(1.0, GN_DetermineCombatRound()));
}

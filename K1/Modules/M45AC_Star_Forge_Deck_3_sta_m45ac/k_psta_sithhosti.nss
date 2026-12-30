#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oSta_sith2 = GetObjectByTag("sta_sith2", 0);
	object oSta_sith3 = GetObjectByTag("sta_sith3", 0);
	object oPC = GetFirstPC();
	ClearAllActions();
	AssignCommand(oSta_sith2, ClearAllActions());
	AssignCommand(oSta_sith3, ClearAllActions());
	ChangeToStandardFaction(oSta_sith2, 1);
	ChangeToStandardFaction(oSta_sith3, 1);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	DelayCommand(0.5, AssignCommand(oSta_sith2, GN_DetermineCombatRound(oPC)));
	DelayCommand(0.5, AssignCommand(oSta_sith3, GN_DetermineCombatRound(oPC)));
	DelayCommand(0.5, GN_DetermineCombatRound(oPC));
}

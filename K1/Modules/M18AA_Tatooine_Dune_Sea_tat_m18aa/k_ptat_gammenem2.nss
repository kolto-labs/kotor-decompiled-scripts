#include "k_inc_tat_v1"

void main() {
	object oTat18_12gurke_01 = GetObjectByTag("tat18_12gurke_01", 0);
	object oTat18_12narka_01 = GetObjectByTag("tat18_12narka_01", 0);
	object oTat18_12ugzak_01 = GetObjectByTag("tat18_12ugzak_01", 0);
	ClearAllActions();
	SetGammoreansDeadGlobal(1);
	ChangeToStandardFaction(oTat18_12narka_01, 1);
	ChangeToStandardFaction(oTat18_12ugzak_01, 1);
	ChangeToStandardFaction(oTat18_12gurke_01, 1);
	AssignCommand(oTat18_12narka_01, GN_DetermineCombatRound());
	AssignCommand(oTat18_12ugzak_01, GN_DetermineCombatRound());
	AssignCommand(oTat18_12gurke_01, GN_DetermineCombatRound());
}

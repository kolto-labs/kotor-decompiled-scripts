#include "k_inc_generic"

void main() {
	object oKadron = GetObjectByTag("kadron", 0);
	object oRo_sold_gren = GetObjectByTag("ro_sold_gren", 0);
	object oPC = GetFirstPC();
	ChangeToStandardFaction(oKadron, 1);
	ChangeToStandardFaction(oRo_sold_gren, 1);
	AssignCommand(oKadron, GN_DetermineCombatRound(oPC));
	AssignCommand(oRo_sold_gren, GN_DetermineCombatRound(oPC));
}

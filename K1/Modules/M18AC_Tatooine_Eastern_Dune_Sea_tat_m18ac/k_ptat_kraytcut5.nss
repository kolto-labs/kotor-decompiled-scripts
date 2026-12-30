#include "k_inc_tat_v1"

void main() {
	object oTat18_kraytdrag = GetObjectByTag("tat18_kraytdrag", 0);
	ChangeToStandardFaction(oTat18_kraytdrag, 6);
	AssignCommand(oTat18_kraytdrag, GN_DetermineCombatRound());
}

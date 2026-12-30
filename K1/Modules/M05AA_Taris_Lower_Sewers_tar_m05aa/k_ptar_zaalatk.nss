#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oTar05_Zaalbar = GetObjectByTag("Tar05_Zaalbar", 0);
	ChangeToStandardFaction(oTar05_Zaalbar, 2);
	AssignCommand(oTar05_Zaalbar, GN_DetermineCombatRound(OBJECT_INVALID));
}

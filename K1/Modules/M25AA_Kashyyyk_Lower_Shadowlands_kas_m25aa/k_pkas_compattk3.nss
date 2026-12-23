#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	object oKas25_drdmkfour1 = GetObjectByTag("kas25_drdmkfour1", 0);
	object oKas25_drdmkfour2 = GetObjectByTag("kas25_drdmkfour2", 0);
	ChangeToStandardFaction(oKas25_drdmkfour1, 1);
	ChangeToStandardFaction(oKas25_drdmkfour2, 1);
	AssignCommand(oKas25_drdmkfour1, GN_DetermineCombatRound(OBJECT_INVALID));
	AssignCommand(oKas25_drdmkfour2, GN_DetermineCombatRound(OBJECT_INVALID));
}

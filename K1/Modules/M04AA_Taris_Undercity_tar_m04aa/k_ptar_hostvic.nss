#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	ChangeToStandardFaction(GetObjectByTag("InfectedOutcastM", 0), 1);
	AssignCommand(GetObjectByTag("InfectedOutcastM", 0), GN_DetermineCombatRound(OBJECT_INVALID));
	ChangeToStandardFaction(GetObjectByTag("InfectedOutcastF", 0), 1);
	AssignCommand(GetObjectByTag("InfectedOutcastF", 0), GN_DetermineCombatRound(OBJECT_INVALID));
}

#include "k_inc_tat_v1"

void main() {
	SetGlobalBoolean("tat_KomadDead", 1);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound();
}

#include "k_inc_man_v1"

void main() {
	SetGlobalBoolean("MAN_HRAKERT_START", 1);
	ChangeToStandardFaction(OBJECT_SELF, 3);
	GN_DetermineCombatRound();
}

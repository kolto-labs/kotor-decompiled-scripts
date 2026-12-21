#include "k_inc_man_early"

void main() {
	SetGlobalBoolean("MAN_HRAKERT_START", 1);
	ChangeToStandardFaction(OBJECT_SELF, 3);
	GN_DetermineCombatRound(OBJECT_INVALID);
 }

#include "k_inc_end_early"

void main() {

	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);
	ClearAllEffects();
	SetMinOneHP(OBJECT_SELF, FALSE);
	GN_DetermineCombatRound();
}

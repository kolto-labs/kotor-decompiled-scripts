#include "k_inc_utility"
#include "k_inc_generic_v1"

void main() {
	SetPlotFlag(OBJECT_SELF, 0);
	SetMinOneHP(OBJECT_SELF, 0);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound(OBJECT_INVALID);
}

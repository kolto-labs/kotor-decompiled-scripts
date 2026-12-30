#include "k_inc_dan_v1"

void main() {
	SetMinOneHP(OBJECT_SELF, 0);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound(GetFirstPC());
}

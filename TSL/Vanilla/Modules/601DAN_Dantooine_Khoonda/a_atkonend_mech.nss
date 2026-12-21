#include "k_inc_ai_old"

void main() {
	DelayCommand(0.2, ChangeToStandardFaction(GetObjectByTag("Mechanic", 0), 1));
	DelayCommand(0.3, GN_OldDetermineCombatRound(OBJECT_INVALID));
}

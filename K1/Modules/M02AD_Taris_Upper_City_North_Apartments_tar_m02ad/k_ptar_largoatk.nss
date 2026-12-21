#include "k_inc_gen_early"

void main() {

	object oSelf = OBJECT_SELF;

	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);

	DelayCommand(0.5, AssignCommand(oSelf, GN_DetermineCombatRound(OBJECT_INVALID)));
}

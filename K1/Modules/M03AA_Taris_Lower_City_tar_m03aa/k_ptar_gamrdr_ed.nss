#include "k_inc_tar_cre"
#include "k_inc_gen_early"

void main() {
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if (GetIsObjectValid(oNearest)) {
		DelayCommand(0.1, GN_DetermineCombatRound(OBJECT_INVALID));
		return;
	}
	DelayCommand(0.1, TAR_CreatureActions(TAR_GAMORREAN_RAIDER));
}

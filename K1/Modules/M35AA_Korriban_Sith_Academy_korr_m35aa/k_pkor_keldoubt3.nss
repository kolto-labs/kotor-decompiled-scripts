#include "k_inc_kor35"

void main() {

	SetKelDoubt(4);

	object oPC = GetFirstPC();

	AdjustAlignment(oPC, ALIGNMENT_LIGHT_SIDE, 3);
	GiveXPToCreature(oPC, 100);

	object oEnt = GetObjectByTag("k35_way_entrance", 0);

	ActionMoveToObject(oEnt, TRUE);
	ActionDoCommand(DestroyObject(OBJECT_SELF));
	SetCommandable(FALSE, OBJECT_SELF);
}

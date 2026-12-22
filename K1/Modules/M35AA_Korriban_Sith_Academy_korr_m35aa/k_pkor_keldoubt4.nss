#include "k_inc_kor35"

void main() {

	SetKelDoubt(2);

	object oSpeaker = GetPCSpeaker();

	GiveXPToCreature(oSpeaker, 50);

	object oEnt = GetObjectByTag("k35_way_entrance", 0);

	ActionMoveToObject(oEnt, TRUE);
	ActionDoCommand(DestroyObject(OBJECT_SELF));
}

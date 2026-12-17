#include "k_inc_kor35"

void main() {

	SetJoinSith(2);

	object oSpeaker = GetPCSpeaker();

	GiveXPToCreature(oSpeaker, 500);
	CreateItemOnObject(sSithSword, oSpeaker, 1);

	object oWP = GetObjectByTag("k35_way_uthar", 0);

	DelayCommand(3.0, ActionMoveToObject(oWP));
}

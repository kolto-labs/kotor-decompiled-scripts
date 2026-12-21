#include "k_inc_kor39"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if (((GetFlag() == FALSE) && (GetEnteringObject() == oNPC))) {
		object oDoor3 = GetObjectByTag("k39_door_trap3", 0);
		AssignCommand(oDoor3, ActionCloseDoor(oDoor3));
		SetLocked(oDoor3, TRUE);
		object oDoor4 = GetObjectByTag("k39_door_trap4", 0);
		AssignCommand(oDoor4, ActionCloseDoor(oDoor4));
		SetLocked(oDoor4, TRUE);
		SetFlag(TRUE);
	}
}

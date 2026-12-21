#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_sith1 = GetObjectByTag("sta_sith1", 0);
	if (((GetEnteringObject() == oNPC) && GetIsObjectValid(oSta_sith1))) {
		UT_NPC_InitConversation("sta_sith1", "", OBJECT_INVALID);
		object oK45_door_bast1 = GetObjectByTag("k45_door_bast1", 0);
		object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
		AssignCommand(oK45_door_bast1, ActionCloseDoor(oK45_door_bast1));
		SetLocked(oK45_door_bast1, 1);
		AssignCommand(oK45_door_bast2, ActionCloseDoor(oK45_door_bast2));
		SetLocked(oK45_door_bast2, 1);
		DelayCommand(0.1, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
	}
}

#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_sith1 = GetObjectByTag("sta_sith1", 0);
	if ((((GetEnteringObject() == oNPC) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) && GetIsObjectValid(oSta_sith1))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		AssignCommand(oSta_sith1, ActionStartConversation(oNPC, "", 0, 0, 1, "", "", "", "", "", ""));
		object oK45_door_bast1 = GetObjectByTag("k45_door_bast1", 0);
		object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
		AssignCommand(oK45_door_bast1, ActionCloseDoor(oK45_door_bast1));
		SetLocked(oK45_door_bast1, 1);
		AssignCommand(oK45_door_bast2, ActionCloseDoor(oK45_door_bast2));
		SetLocked(oK45_door_bast2, 1);
	}
}

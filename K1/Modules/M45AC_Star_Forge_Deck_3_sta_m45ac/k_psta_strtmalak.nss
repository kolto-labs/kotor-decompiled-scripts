#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if ((GetEnteringObject() == oNPC) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == FALSE)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		UT_NPC_InitConversation("sta45c_cutscene2", "", OBJECT_INVALID);
		object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
		AssignCommand(oK45_door_bast2, ActionCloseDoor(oK45_door_bast2));
		SetLocked(oK45_door_bast2, 1);
	}
}

#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	if (((GetEnteringObject() == oNPC) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0))) {
		object oNearestSta_invis_bast_conv = GetNearestObjectByTag("sta_invis_bast_conv", OBJECT_SELF, 1);
		object oNearestBastila = GetNearestObjectByTag("Bastila", OBJECT_SELF, 1);
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		if (GetIsObjectValid(oNearestSta_invis_bast_conv)) {
			DelayCommand(0.1, AssignCommand(oNearestSta_invis_bast_conv, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
			object oK45_door_bast1 = GetObjectByTag("k45_door_bast1", 0);
			object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
			AssignCommand(oK45_door_bast2, ActionCloseDoor(oK45_door_bast2));
			SetLocked(oK45_door_bast2, 1);
		}
	}
}

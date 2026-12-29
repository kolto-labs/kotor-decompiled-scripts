#include "k_inc_utility"

// Prototypes
int sub4(object objectParam1);

int sub4(object objectParam1) {
	int int1;
	object oNPC;
	object oBodyItem = GetItemInSlot(1, objectParam1);
	if (!GetIsObjectValid(objectParam1)) {
		int1 = 0;
		while (int1 < GetPartyMemberCount()) {
			oNPC = GetPartyMemberByIndex(int1);
			oBodyItem = GetItemInSlot(1, oNPC);
			if (GetTag(oBodyItem) == "ptar_sitharmor") {
				return 1;
			}
			(int1++);
		}
		return 0;
	}
	return (GetTag(oBodyItem) == "ptar_sitharmor");
}

void main() {
	object oEntering = GetEnteringObject();
	string sTag = GetTag(oEntering);
	if (((sTag == "drunk021") || (sTag == "drunk022")) || (sTag == "drunk023")) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		}
		else {
			if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
			}
			else {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
			}
		}
	}
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03)) && sub4(OBJECT_INVALID)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_NPC_InitConversation("drunk021", "", OBJECT_INVALID);
	}
}

#include "k_inc_utility"

void sub4();

void sub4() {
	object oCarth_head = GetObjectByTag("carth_head", 0);
	object oCarth_chest = GetObjectByTag("carth_chest", 0);
	object oCarth_left = GetObjectByTag("carth_left", 0);
	object oCarth_right = GetObjectByTag("carth_right", 0);
	object oInvItem;
	if (GetIsObjectValid(GetItemInSlot(0, GetObjectByTag("Carth", 0)))) {
		GiveItem(GetItemInSlot(0, GetObjectByTag("Carth", 0)), oCarth_head);
		oInvItem = GetFirstItemInInventory(oCarth_head);
		GiveItem(oInvItem, GetObjectByTag("sta_carth", 0));
		DelayCommand(0.1, AssignCommand(GetObjectByTag("sta_carth", 0), ActionEquipItem(oInvItem, 0, 1)));
	}
	if (GetIsObjectValid(GetItemInSlot(1, GetObjectByTag("Carth", 0)))) {
		GiveItem(GetItemInSlot(1, GetObjectByTag("Carth", 0)), oCarth_chest);
		oInvItem = GetFirstItemInInventory(oCarth_chest);
		GiveItem(oInvItem, GetObjectByTag("sta_carth", 0));
		DelayCommand(0.1, AssignCommand(GetObjectByTag("sta_carth", 0), ActionEquipItem(oInvItem, 1, 1)));
	}
}

void main() {
	object oPC = GetFirstPC();
	object oSta_carth = GetObjectByTag("sta_carth", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oSta_invis_bastila = GetObjectByTag("sta_invis_bastila", 0);
	object oNearestSta_bastila = GetNearestObjectByTag("sta_bastila", OBJECT_SELF, 1);
	location lLoc = GetLocation(GetObjectByTag("sta_carth_copy", 0));
	if (((GetEnteringObject() == oPC) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == FALSE)) && GetGlobalBoolean("STA_MALAK_DEAD")) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		if (GetGlobalBoolean("STA_MALAK_DEAD") && GetGlobalBoolean("K_PSTA_BASTSAVE")) {
			object oSta_way_bastend = GetObjectByTag("sta_way_bastend", 0);
			location lLoc2 = GetLocation(oSta_way_bastend);
			UT_CreateObject(1, "sta_bastila", lLoc2);
		}
		if (GetGlobalNumber("G_FinalChoice") == 2) {
			SpawnAvailableNPC(2, lLoc);
			DelayCommand(0.5, sub4());
			DelayCommand(5.0, DestroyObject(GetObjectByTag("Carth", 0), 0.0, 0, 0.0));
		}
		object oSta_way_carth = GetObjectByTag("sta_way_carth", 0);
		location location5 = GetLocation(oSta_way_carth);
		UT_CreateObject(1, "sta_carth", location5);
	}
	AssignCommand(oSta_invis_bastila, ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
}

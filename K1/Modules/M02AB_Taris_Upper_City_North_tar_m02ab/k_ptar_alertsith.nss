#include "k_inc_utility"

// Prototypes
int sub1(object objectParam1);

int sub1(object objectParam1) {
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
	int int1 = (GetGlobalBoolean("TAR_PAPERSSHOWN") || sub1(OBJECT_INVALID));
	if (!int1) {
		UT_NPC_InitConversation("SithGuard", "", OBJECT_INVALID);
	}
	else {
		if (GetGlobalBoolean("tar_upelev") == FALSE) {
			SetGlobalBoolean("tar_upelev", 1);
			GivePlotXP("tar_misc", 5);
			CreateObject(1, "tar02_ithbrutal", GetLocation(GetObjectByTag("tar02_wpithorian", 0)), 0);
			CreateObject(1, "tar02_racistboy", GetLocation(GetObjectByTag("tar02_wpracboy", 0)), 0);
			CreateObject(1, "tar02_racistgirl", GetLocation(GetObjectByTag("tar02_wpracgirl", 0)), 0);
		}
		ClearAllActions();
		ActionOpenDoor(OBJECT_SELF);
	}
}

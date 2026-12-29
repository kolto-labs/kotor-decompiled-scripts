#include "k_inc_utility"

// Prototypes
int sub2(object objectParam1);

int sub2(object objectParam1) {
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
	object oSithGuard = GetObjectByTag("SithGuard", 0);
	int int1 = ((GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "ptar_sithpapers")) && UT_GetTalkedToBooleanFlag(oSithGuard)) || sub2(OBJECT_INVALID));
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF)) && GetIsPC(oEntering)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_NPC_InitConversation("SithGuard", "", GetObjectByTag("tar02_wppcguard", 0));
	}
}

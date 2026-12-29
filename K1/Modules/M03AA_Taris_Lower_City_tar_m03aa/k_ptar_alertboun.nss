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
	if (sub1(OBJECT_INVALID)) {
		UT_NPC_InitConversation("tar03_cantguard", "", OBJECT_INVALID);
	}
	else {
		ClearAllActions();
		ActionOpenDoor(OBJECT_SELF);
	}
}

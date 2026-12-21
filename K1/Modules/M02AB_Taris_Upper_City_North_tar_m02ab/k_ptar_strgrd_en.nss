#include "k_inc_tar"

void main() {
	object oEntering = GetEnteringObject();
	object oSithGuard = GetObjectByTag("SithGuard", 0);
	int bHasAccess = ((GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "ptar_sithpapers")) && UT_GetTalkedToBooleanFlag(oSithGuard)) || TAR_GetWearingSithArmor(OBJECT_INVALID));
	if (((!UT_GetTalkedToBooleanFlag(OBJECT_SELF)) && GetIsPC(oEntering))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_NPC_InitConversation("SithGuard", "", GetObjectByTag("tar02_wppcguard", 0));
	}
}

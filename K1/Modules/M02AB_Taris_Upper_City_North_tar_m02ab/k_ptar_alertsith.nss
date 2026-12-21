#include "k_inc_tar"

void main() {
	int bHasAccess = (GetGlobalBoolean("TAR_PAPERSSHOWN") || TAR_GetWearingSithArmor(OBJECT_INVALID));
	if ((!bHasAccess)) {
		UT_NPC_InitConversation("SithGuard", "", OBJECT_INVALID);
	}
	else {
		if ((GetGlobalBoolean("tar_upelev") == 0)) {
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

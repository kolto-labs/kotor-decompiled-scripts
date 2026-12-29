#include "k_inc_utility"
#include "k_inc_debug"

 void main() {
 	int int1;
 	object object1;
 	object oMission = GetObjectByTag("mission", 0);
 	object oNearestTar05_wpmissiondoor = GetNearestObjectByTag("tar05_wpmissiondoor", OBJECT_SELF, 1);
 	string sTag = GetTag(OBJECT_SELF);
 	SetPartyLeader((-1));
 	Db_PostString("TALKING...", 5, 5, 5.0);
 	ClearAllActions();
 	UT_NPC_InitConversation(sTag, "", OBJECT_INVALID);
 }

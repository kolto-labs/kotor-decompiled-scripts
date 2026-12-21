#include "k_inc_utility"

void main() {
	int nGlobal = GetGlobalNumber("KOR_DUEL_NUM");
	nGlobal = (nGlobal + 1);
	SetGlobalNumber("KOR_DUEL_NUM", nGlobal);
	SetGlobalFadeOut(1.0, 3.0, 0.0, 0.0, 0.0);
	object oPC = GetFirstPC();
	object oK35_way_pcduel = GetObjectByTag("k35_way_pcduel", 0);
	object oK35_way_captive = GetObjectByTag("k35_way_captive", 0);
	AssignCommand(oPC, ActionJumpToObject(oK35_way_pcduel, 1));
	location lLocation = GetLocation(oK35_way_captive);
	UT_CreateObject(1, "kor35_captive5", lLocation);
	object oKor35_captive5 = GetObjectByTag("kor35_captive5", 0);
	SetMinOneHP(oKor35_captive5, 0);
	NoClicksFor(3.2);
	DelayCommand(3.0, UT_NPC_InitConversation("kor35_captive5", "", OBJECT_INVALID));
	if ((nGlobal >= 3)) {
		object oKor35_sithduel = GetObjectByTag("kor35_sithduel", 0);
		object oK35_way_entrance = GetObjectByTag("k35_way_entrance", 0);
		AssignCommand(oKor35_sithduel, ActionMoveToObject(oK35_way_entrance, 1, 1.0));
		DelayCommand(10.0, DestroyObject(oKor35_sithduel, 0.0, 0, 0.0));
		AssignCommand(oKor35_sithduel, SetCommandable(0, OBJECT_SELF));
	}
	SetGlobalFadeIn(3.0, 1.0, 0.0, 0.0, 0.0);
}

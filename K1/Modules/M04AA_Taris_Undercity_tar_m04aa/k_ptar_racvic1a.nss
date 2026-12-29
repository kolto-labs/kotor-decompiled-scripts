#include "k_inc_utility"

void sub3(location locationParam1);
void sub1(object objectParam1);

void sub3(location locationParam1) {
	CreateObject(1, "tar04_rakghoulvi", locationParam1, 0);
}

void sub1(object objectParam1) {
	location lLoc = GetLocation(objectParam1);
	object oPtar_wpgraveyard = GetObjectByTag("ptar_wpgraveyard", 0);
	UT_TeleportPartyMember(objectParam1, GetLocation(oPtar_wpgraveyard));
	sub3(lLoc);
}

void main() {
	object oRakghoulvic00 = GetObjectByTag("rakghoulvic00", 0);
	object oRakghoulvic01 = GetObjectByTag("rakghoulvic01", 0);
	object oRakghoulvic02 = GetObjectByTag("rakghoulvic02", 0);
	PlaySound("cs_ghoulchange");
	sub1(oRakghoulvic00);
	sub1(oRakghoulvic01);
	sub1(oRakghoulvic02);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}

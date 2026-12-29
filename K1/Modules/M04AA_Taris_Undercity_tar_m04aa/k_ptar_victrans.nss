#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	location lLoc = GetLocation(objectParam1);
	object oPtar_wpgraveyard = GetObjectByTag("ptar_wpgraveyard", 0);
	UT_TeleportPartyMember(objectParam1, GetLocation(oPtar_wpgraveyard));
	CreateObject(1, "tar04_rakghoul", lLoc, 0);
}

void main() {
	sub1(GetObjectByTag("rakghoulvic00", 0));
	sub1(GetObjectByTag("rakghoulvic01", 0));
	sub1(GetObjectByTag("rakghoulvic02", 0));
}

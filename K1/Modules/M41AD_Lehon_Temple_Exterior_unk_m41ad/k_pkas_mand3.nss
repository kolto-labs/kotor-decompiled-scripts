#include "k_inc_util_old"

void sub2(string stringParam1, location locationParam2);

void sub2(string stringParam1, location locationParam2) {
	CreateObject(1, stringParam1, locationParam2, 0);
}

void main() {
	string string1 = "kas25_mandalor02";
	string string2 = "kas25_mandalor03";
	location lLoc = GetLocation(GetNearestObjectByTag("kas25_wp_mandenc2", OBJECT_SELF, 1));
	location lLoc2 = GetLocation(GetNearestObjectByTag("kas25_wp_mandenc3", OBJECT_SELF, 1));
	UT_ActionPauseConversation(2.6);
	sub2(string1, lLoc);
	DelayCommand(0.4, sub2(string2, lLoc2));
}

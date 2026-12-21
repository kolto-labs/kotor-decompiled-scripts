#include "k_inc_utility"

int StartingConditional() {
	string sParam = GetScriptStringParameter();
	object object1;
	if ((sParam == "")) {
		object1 = OBJECT_SELF;
	}
	else {
		object1 = GetNearestObjectByTag(sParam, GetPartyLeader(), 1);
	}
	return UT_GetTalkedToBooleanFlag(object1);
}

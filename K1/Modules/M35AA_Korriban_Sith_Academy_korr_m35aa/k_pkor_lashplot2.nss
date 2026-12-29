#include "k_inc_utility"

void main() {
	SetGlobalNumber("KOR_LASHOWE_PLOT", 4);
	object oK35_way_lashowe = GetObjectByTag("k35_way_lashowe", 0);
	location location1 = GetLocation(oK35_way_lashowe);
	ActionPauseConversation();
	UT_CreateObject(1, "kor35_lashowe", location1);
	ActionResumeConversation();
}

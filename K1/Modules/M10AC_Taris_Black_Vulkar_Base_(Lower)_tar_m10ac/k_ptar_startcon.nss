#include "k_inc_utility"

void main() {
	if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		ActionStartConversation(GetLastUsedBy(), "", 0, 0, 0, "", "", "", "", "", "");
	}
	else {
		ShowUpgradeScreen(OBJECT_INVALID);
	}
}

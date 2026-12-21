#include "k_inc_utility"

void main() {
	if ((GetGlobalBoolean("EBO_LURZE_CODE") == 0)) {
		BarkString(OBJECT_INVALID, 37668);
	}
	if (((GetGlobalBoolean("EBO_LURZE_CODE") == 1) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0);
	}
}

#include "k_inc_utility"

void main() {
	if ((GetGlobalNumber("000_Workbench") == 0)) {
		SetGlobalNumber("000_Workbench", 1);
		ActionStartConversation(GetLastUsedBy(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
	}
	else {
		ShowUpgradeScreen(OBJECT_INVALID, GetLastUsedBy(), 0, 0, "");
	}
}

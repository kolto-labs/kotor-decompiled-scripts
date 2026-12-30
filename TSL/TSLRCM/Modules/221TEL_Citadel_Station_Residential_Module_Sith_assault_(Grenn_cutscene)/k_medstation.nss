#include "k_inc_utility"

void main() {
	if ((GetGlobalNumber("000_MedStation") == 0)) {
		SetGlobalNumber("000_MedStation", 1);
		ActionStartConversation(GetLastUsedBy(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
	}
	else {
		ShowChemicalUpgradeScreen(GetLastUsedBy());
	}
}

#include "k_inc_utility"

void main() {
	object oUser = GetLastUsedBy();
	SetGlobalNumber("KOR_DOOR33A", 2);
	ActionStartConversation(oUser, "", 0, 0, 0, "", "", "", "", "", "");
}

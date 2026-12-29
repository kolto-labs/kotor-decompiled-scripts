#include "k_inc_utility"

void main() {
	object object1 = GetLastUsedBy();
	SetGlobalNumber("KOR_DOOR33A", 2);
	ActionStartConversation(object1, "", 0, 0, 0, "", "", "", "", "", "");
}

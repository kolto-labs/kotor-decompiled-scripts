#include "k_inc_fab"

void main() {
	if ((GetGlobalNumber("101PER_Revan_End") == 0)) {
		ActionStartConversation(GetFirstPC(), "bastila", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0);
	}
	else {
		if ((!GetIsObjectValid(GetObjectByTag("bastila_holo", 0)))) {
			object object3 = FAB_Spawn("bastila_holo", 0);
			AssignCommand(object3, ClearAllActions());
			AssignCommand(object3, ActionStartConversation(GetFirstPC(), "bastila", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}

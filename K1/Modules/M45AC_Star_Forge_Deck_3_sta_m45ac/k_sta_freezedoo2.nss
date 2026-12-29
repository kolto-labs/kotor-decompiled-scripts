#include "k_inc_utility"

void main() {
	if (GetIsPC(GetEnteringObject())) {
		AssignCommand(GetObjectByTag("sta_invis_freeze", 0), ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", ""));
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}

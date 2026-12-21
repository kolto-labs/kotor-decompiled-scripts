#include "k_inc_dan"

void main() {
	if ((HasNeverTriggered() && GetIsPC(GetEnteringObject()))) {
		AssignCommand(GetObjectByTag("man26_sithneg", 0), ClearAllActions());
		AssignCommand(GetObjectByTag("man26_sithneg", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
	}
}

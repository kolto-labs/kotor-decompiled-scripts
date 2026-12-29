#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		object object3 = GetBastila();
		if ((GetGlobalBoolean("DAN_BASTM_DONE") == FALSE) && GetGlobalBoolean("DAN_STARMAP_DONE")) {
			SetGlobalNumber("DAN_BASTILA_ZONE", 6);
			AssignCommand(object3, ClearAllActions());
			AssignCommand(oEntering, ClearAllActions());
			AssignCommand(object3, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", "", 0));
		}
	}
}

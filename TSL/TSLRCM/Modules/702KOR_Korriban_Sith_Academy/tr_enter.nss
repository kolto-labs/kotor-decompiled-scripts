#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPC(oEntering))) {
		return;
	}
	object oDarthSion = GetObjectByTag("DarthSion", 0);
	if ((!GetIsObjectValid(oDarthSion))) {
		return;
	}
	if ((!GetLocalBoolean(OBJECT_SELF, 40))) {
		SetLocalBoolean(OBJECT_SELF, 40, 1);
		AssignCommand(oDarthSion, ClearAllActions());
		AssignCommand(oDarthSion, ActionStartConversation(GetFirstPC(), "sion", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}

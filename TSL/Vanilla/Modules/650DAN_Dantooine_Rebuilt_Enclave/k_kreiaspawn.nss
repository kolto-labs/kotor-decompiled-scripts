#include "k_inc_utility"

void main() {
	if ((GetGlobalNumber("650DAN_Revelation") == 1)) {
		return;
	}
	if ((!GetIsPC(GetEnteringObject()))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 30)) {
		return;
	}
	object oWP_KREIA_SPAWN = GetObjectByTag("WP_KREIA_SPAWN", 0);
	CreateObject(1, "p_kreia003", GetLocation(oWP_KREIA_SPAWN), 0);
	object oKreia = GetObjectByTag("Kreia", 0);
	object oDanCourt = GetObjectByTag("DanCourt", 0);
	if (GetIsObjectValid(oKreia)) {
		SetLocalBoolean(OBJECT_SELF, 30, 1);
		AssignCommand(oKreia, ClearAllActions());
		AssignCommand(oDanCourt, ActionStartConversation(GetFirstPC(), "650Kreia", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}

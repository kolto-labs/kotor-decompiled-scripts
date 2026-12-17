#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	object oComputerPanel = GetObjectByTag("ComputerPanel", 0);
	if (GetIsObjectValid(oComputerPanel)) {
		location lLocation = GetLocation(oComputerPanel);
		vector struct2 = GetPositionFromLocation(lLocation);
		object oBithstst = GetObjectByTag("Bithstst", 0);
		if (GetIsObjectValid(oBithstst)) {
			AssignCommand(oBithstst, SetFacingPoint(struct2));
			AssignCommand(oBithstst, ActionPlayAnimation(15, 1.0, (-1.0)));
			AssignCommand(oBithstst, SetLockOrientationInDialog(oComputerPanel, 1));
		}
	}
}

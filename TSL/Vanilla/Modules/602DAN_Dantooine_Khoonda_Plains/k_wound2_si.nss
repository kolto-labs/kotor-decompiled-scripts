#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	if (((GetGlobalNumber("602DAN_Wounded2_State") < 2) && (GetGlobalNumber("601DAN_Battle_Mili") == 0))) {
		SetOrientOnClick(OBJECT_SELF, 0);
		SetLockOrientationInDialog(OBJECT_SELF, 1);
		AssignCommand(OBJECT_SELF, ActionPlayAnimation(23, 1.0, (-1.0)));
	}
}

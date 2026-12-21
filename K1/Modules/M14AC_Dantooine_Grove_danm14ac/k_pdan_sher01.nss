#include "k_inc_dan_mid"

void main() {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound(OBJECT_INVALID);
	SignalEvent(GetObjectByTag("dan14ac_duros03", 0), EventUserDefined(50));
	SignalEvent(GetObjectByTag("dan14ac_duros04", 0), EventUserDefined(50));
	SignalEvent(GetObjectByTag("dan14ac_mand03", 0), EventUserDefined(50));
	SignalEvent(GetObjectByTag("dan14ac_mand04", 0), EventUserDefined(50));
}

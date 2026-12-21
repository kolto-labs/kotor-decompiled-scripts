#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	object oPartpile = GetObjectByTag("partpile", 0);
	if (GetIsObjectValid(oPartpile)) {
		location lLocation = GetLocation(oPartpile);
		vector struct2 = GetPositionFromLocation(lLocation);
		object oGuron = GetObjectByTag("guron", 0);
		if (GetIsObjectValid(oGuron)) {
			AssignCommand(oGuron, SetFacingPoint(struct2));
			AssignCommand(oGuron, ActionPlayAnimation(29, 1.0, (-1.0)));
		}
	}
}

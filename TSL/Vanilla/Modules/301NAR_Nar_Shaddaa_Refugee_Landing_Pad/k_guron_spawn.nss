#include "k_inc_generic"

// Prototypes
void sub2(int intParam1);

void sub2(int intParam1) {
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	sub2(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	object oPartpile = GetObjectByTag("partpile", 0);
	if (GetIsObjectValid(oPartpile)) {
		location lLoc = GetLocation(oPartpile);
		vector struct2 = GetPositionFromLocation(lLoc);
		object oGuron = GetObjectByTag("guron", 0);
		if (GetIsObjectValid(oGuron)) {
			AssignCommand(oGuron, SetFacingPoint(struct2));
			AssignCommand(oGuron, ActionPlayAnimation(29, 1.0, (-1.0)));
		}
	}
}

#include "k_inc_generic"

// Prototypes
void sub4(int intParam1);
void sub3(int intParam1);
void sub2(int intParam1);

void sub4(int intParam1) {
}

void sub3(int intParam1) {
	SetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_THRESHOLD, intParam1);
}

void sub2(int intParam1) {
	SetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_PERCENTAGE, intParam1);
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	SetNPCAIStyle(OBJECT_SELF, 6);
	sub2(25);
	sub3(60);
	sub4(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	effect efSpeedInc = EffectMovementSpeedIncrease(600);
	ApplyEffectToObject(2, efSpeedInc, OBJECT_SELF, 0.0);
}

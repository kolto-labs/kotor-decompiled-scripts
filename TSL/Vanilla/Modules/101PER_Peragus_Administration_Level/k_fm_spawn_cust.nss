#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_treasure"

// Prototypes
void sub11(int intParam1);
void sub10(int intParam1);
void sub2(int intParam1);

void sub11(int intParam1) {
	SetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_PERCENTAGE, intParam1);
}

void sub10(int intParam1) {
	SetLocalNumber(OBJECT_SELF, SW_NUMBER_HEALERAI_THRESHOLD, intParam1);
}

void sub2(int intParam1) {
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_COMBAT_ROUND_END, 1);
	sub2(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
	int nGlobal = GetGlobalNumber("G_PC_LEVEL");
	int int3 = (Random((nGlobal * 2)) + 1);
	sub10(int3);
	sub11(7);
	effect efVisual = EffectVisualEffect(8001, 0);
	DelayCommand(0.5, ApplyEffectToObject(1, efVisual, OBJECT_SELF, 5.0));
}

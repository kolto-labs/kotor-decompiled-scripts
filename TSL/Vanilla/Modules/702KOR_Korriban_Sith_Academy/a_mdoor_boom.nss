#include "k_inc_utility"

// Prototypes
void sub1(object objectParam1);

void sub1(object objectParam1) {
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(objectParam1), 0.0);
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "pl_thorium"), 0.0, 0, 0.0, 0);
			break;
		case 1:
			{
				int int3 = 0;
				while ((int3 <= 4)) {
					ActionWait(((IntToFloat(int3) / 2) * 0.3));
					ActionDoCommand(sub1(GetObjectByTag("WP_BOMB1", int3)));
					(int3++);
				}
				object oDoor_thorium = GetObjectByTag("door_thorium", 0);
				SetLocked(oDoor_thorium, 0);
				DelayCommand(0.5, AssignCommand(oDoor_thorium, ActionOpenDoor(oDoor_thorium)));
			}
			break;
	}
}

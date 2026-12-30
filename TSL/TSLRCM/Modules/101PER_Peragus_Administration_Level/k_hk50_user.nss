#include "k_inc_generic"

// Prototypes
void sub2(object objectParam1);

void sub2(object objectParam1) {
	effect efVisual = EffectVisualEffect(3010, 0);
	effect efDeath = EffectDeath(0, 1, 0);
	location lLoc = GetLocation(objectParam1);
	ApplyEffectAtLocation(0, efVisual, lLoc, 0.0);
	int int1 = 20;
	int int2;
	int int3 = 42;
	effect efDamage;
	effect efPush = EffectForcePushTargeted(lLoc, 0);
	object oShapeObject;
	int int4 = GetOwnerDemolitionsSkill(objectParam1);
	if (int4 > 0) {
		int3 = (int3 + ((3 * int4) / 2));
	}
	float float1 = 3.3;
	if (int4 > 0) {
		float1 = (float1 + (0.1 * int4));
	}
	oShapeObject = GetFirstObjectInShape(4, float1, lLoc, 1, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		if ((!GetIsNeutral(oShapeObject, OBJECT_SELF)) && (oShapeObject != OBJECT_SELF)) {
			int3 = GetReflexAdjustedDamage(int3, oShapeObject, int1, 0, OBJECT_SELF);
			efDamage = EffectDamage(int3, 4096, 0);
			ApplyEffectToObject(0, efPush, oShapeObject, 0.0);
			ApplyEffectToObject(0, efDamage, oShapeObject, 0.0);
		}
		oShapeObject = GetNextObjectInShape(4, float1, lLoc, 1, 1, [0.0,0.0,0.0]);
	}
	SetMinOneHP(objectParam1, 0);
	ApplyEffectToObject(2, efDeath, objectParam1, 0.0);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1006) {
		if ((GetCurrentHitPoints(OBJECT_SELF) == 1) && (GetLocalBoolean(OBJECT_SELF, 34) == FALSE)) {
			SetLocalBoolean(OBJECT_SELF, 34, 1);
			object o151HARDoor = GetObjectByTag("151HARDoor", 0);
			SetLocked(o151HARDoor, 0);
			AssignCommand(o151HARDoor, ActionOpenDoor(o151HARDoor));
			ClearAllEffects();
			ClearAllActions();
			CancelCombat(OBJECT_SELF);
			AssignCommand(OBJECT_SELF, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			SetCommandable(1, OBJECT_SELF);
			AssignCommand(OBJECT_SELF, ClearAllActions());
			AssignCommand(OBJECT_SELF, ActionUnequipItem(GetItemInSlot(4, OBJECT_SELF), 0));
			AssignCommand(OBJECT_SELF, ActionPlayAnimation(21, 1.0, (-1.0)));
			AssignCommand(OBJECT_SELF, ActionWait(1.0));
			AssignCommand(OBJECT_SELF, ActionBarkString(104130));
			AssignCommand(OBJECT_SELF, ActionWait(2.0));
			AssignCommand(OBJECT_SELF, ActionBarkString(104127));
			AssignCommand(OBJECT_SELF, ActionWait(1.5));
			AssignCommand(OBJECT_SELF, ActionBarkString(104128));
			AssignCommand(OBJECT_SELF, ActionWait(1.5));
			AssignCommand(OBJECT_SELF, ActionBarkString(104129));
			AssignCommand(OBJECT_SELF, ActionWait(1.5));
			AssignCommand(OBJECT_SELF, ActionDoCommand(sub2(OBJECT_SELF)));
			AssignCommand(OBJECT_SELF, ActionWait(1.5));
		}
	}
}

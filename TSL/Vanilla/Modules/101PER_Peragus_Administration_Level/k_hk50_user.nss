#include "k_inc_generic"

void DetonateHK50(object oDroid) {
	effect efVisual = EffectVisualEffect(3010, 0);
	effect efDeath = EffectDeath(0, 1, 0);
	location lDroid = GetLocation(oDroid);
	ApplyEffectAtLocation(0, efVisual, lDroid, 0.0);
	int nReflexDC = 20;
	int nUnused;
	int nDamage = 42;
	effect efDamage;
	effect efPush = EffectForcePushTargeted(lDroid, 0);
	object oTarget;
	int nDemolitions = GetOwnerDemolitionsSkill(oDroid);
	if ((nDemolitions > 0)) {
		nDamage = (nDamage + ((3 * nDemolitions) / 2));
	}
	float fRadius = 3.3;
	if ((nDemolitions > 0)) {
		fRadius = (fRadius + (0.1 * nDemolitions));
	}
	oTarget = GetFirstObjectInShape(4, fRadius, lDroid, 1, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oTarget)) {
		if (((!GetIsNeutral(oTarget, OBJECT_SELF)) && (oTarget != OBJECT_SELF))) {
			nDamage = GetReflexAdjustedDamage(nDamage, oTarget, nReflexDC, 0, OBJECT_SELF);
			efDamage = EffectDamage(nDamage, 4096, 0);
			ApplyEffectToObject(0, efPush, oTarget, 0.0);
			ApplyEffectToObject(0, efDamage, oTarget, 0.0);
		}
		oTarget = GetNextObjectInShape(4, fRadius, lDroid, 1, 1, [0.0,0.0,0.0]);
	}
	SetMinOneHP(oDroid, 0);
	ApplyEffectToObject(2, efDeath, oDroid, 0.0);
}

void main() {
	int nUserEvent = GetUserDefinedEventNumber();
	if ((nUserEvent == 1006)) {
		if (((GetCurrentHitPoints(OBJECT_SELF) == 1) && (GetLocalBoolean(OBJECT_SELF, 34) == 0))) {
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
			AssignCommand(OBJECT_SELF, ActionDoCommand(DetonateHK50(OBJECT_SELF)));
			AssignCommand(OBJECT_SELF, ActionWait(1.5));
		}
	}
}

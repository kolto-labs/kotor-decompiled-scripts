#include "k_inc_generic"

// Prototypes
void sub1();

void sub1() {
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
	SetCommandable(1, OBJECT_SELF);
	ClearAllEffects();
	ClearAllActions();
	ActionWait(1.0);
	ActionPlayAnimation(41, 1.0, 1.5);
	ActionWait(2.0);
	DelayCommand(2.0, SetMinOneHP(OBJECT_SELF, 0));
	DelayCommand(2.0, ApplyEffectToObject(2, EffectDeath(0, 1, 0), OBJECT_SELF, 0.0));
	int int1 = 0;
	int1 = 0;
	while (int1 < 3) {
		{
			object oSionDoor = GetObjectByTag("SionDoor", int1);
			SetLocked(oSionDoor, 0);
		}
		(int1++);
	}
}

void main() {
	int nParam1 = GetScriptParameter(1);
	object oDarthSion = GetObjectByTag("DarthSion", 0);
	switch (nParam1) {
		case 0:
			{
				effect effect1 = EffectMovementSpeedDecrease(50);
				AssignCommand(oDarthSion, ClearAllActions());
				ApplyEffectToObject(1, effect1, oDarthSion, 10.0);
			}
			DelayCommand(1.0, AssignCommand(oDarthSion, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_sion", 0)), 0)));
			DelayCommand(1.0, AssignCommand(GetFirstPC(), ActionMoveToLocation(GetLocation(GetObjectByTag("wp_pc_sion", 0)), 0)));
			DelayCommand(1.0, AssignCommand(GetFirstPC(), ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("wp_pc_sion", 0))))));
			break;
		case 1:
			SetLightsaberPowered(oDarthSion, 1, 1, 1);
			break;
		case 2:
			AssignCommand(oDarthSion, ActionJumpToLocation(GetLocation(GetObjectByTag("wp_sion", 0))));
			AssignCommand(GetFirstPC(), ActionJumpToLocation(GetLocation(GetObjectByTag("wp_pc_sion", 0))));
			DelayCommand(1.2, SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0));
			SetLightsaberPowered(oDarthSion, 1, 0, 1);
			break;
		case 3:
			DelayCommand(0.2, sub1());
			break;
		case 4:
			SetGlobalFadeIn(0.3, 1.5, 0.0, 0.0, 0.0);
			break;
	}
}

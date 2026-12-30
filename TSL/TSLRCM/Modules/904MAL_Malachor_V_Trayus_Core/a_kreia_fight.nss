#include "k_inc_generic"

// Prototypes
void sub1();

void sub1() {
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
	SetCommandable(1, OBJECT_SELF);
	ClearAllEffects();
	ClearAllActions();
	ActionWait(1.0);
	DelayCommand(1.0, SetMinOneHP(OBJECT_SELF, 0));
	AssignCommand(OBJECT_SELF, ActionPlayAnimation(26, 1.0, (-1.0)));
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
	object oKreia = GetObjectByTag("Kreia", 0);
	switch (nParam1) {
		case 0:
			{
				object oC_lightsaber001 = CreateObject(1, "c_lightsaber001", GetLocation(GetObjectByTag("sp_saber1", 0)), 0);
				object oC_lightsaber002 = CreateObject(1, "c_lightsaber002", GetLocation(GetObjectByTag("sp_saber2", 0)), 0);
				object oC_lightsaber003 = CreateObject(1, "c_lightsaber003", GetLocation(GetObjectByTag("sp_saber3", 0)), 0);
				DelayCommand(1.0, SetLightsaberPowered(oC_lightsaber001, 1, 1, 1));
				DelayCommand(1.0, SetLightsaberPowered(oC_lightsaber002, 1, 1, 1));
				DelayCommand(1.0, SetLightsaberPowered(oC_lightsaber003, 1, 1, 1));
			}
			break;
		case 1:
			ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(oKreia) - GetCurrentHitPoints(oKreia))), oKreia, 0.0);
			break;
		case 2:
			{
				int int5 = 0;
				int5 = 0;
				while (int5 < 3) {
					DelayCommand(0.1, DestroyObject(GetObjectByTag("LightsaberFloat", int5), 0.0, 0, 0.0, 0));
					(int5++);
				}
			}
			break;
		case 3:
			DelayCommand(0.2, sub1());
			break;
		case 4:
			DestroyObject(GetItemInSlot(4, oKreia), 0.0, 0, 0.0, 0);
			ChangeObjectAppearance(oKreia, 651);
			break;
		case 5:
	}
}

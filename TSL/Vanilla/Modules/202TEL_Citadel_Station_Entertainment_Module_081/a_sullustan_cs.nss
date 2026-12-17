#include "k_inc_generic"
#include "k_inc_fakecombat"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oMerc01 = GetObjectByTag("merc01", 0);
	object object3 = GetObjectByTag("merc01", 1);
	object oSullustan = GetObjectByTag("sullustan", 0);
	switch (nParam1) {
		case 0:
			AssignCommand(oMerc01, ClearAllActions());
			AssignCommand(object3, ClearAllActions());
			DelayCommand(0.5, AssignCommand(oMerc01, ActionEquipMostDamagingRanged(OBJECT_INVALID)));
			DelayCommand(0.5, AssignCommand(object3, ActionEquipMostDamagingRanged(OBJECT_INVALID)));
			DelayCommand(0.8, ActionDoCommand(ChangeToStandardFaction(oMerc01, 1)));
			DelayCommand(0.8, ActionDoCommand(ChangeToStandardFaction(object3, 1)));
			break;
		case 1:
			ChangeToStandardFaction(oSullustan, 2);
			AssignCommand(oSullustan, ActionPlayAnimation(18, 1.0, (-1.0)));
			FAI_EnableFakeMode(oMerc01, 4);
			FAI_EnableFakeMode(object3, 4);
			DelayCommand(0.5, FAI_PerformFakeAttack(oMerc01, oSullustan, 0));
			DelayCommand(0.6, AssignCommand(object3, ActionEquipMostDamagingRanged(OBJECT_INVALID)));
			DelayCommand(1.1, AssignCommand(object3, ActionDoCommand(CutsceneAttack(oSullustan, 217, 3, GetCurrentHitPoints(oSullustan)))));
			break;
		case 2:
			break;
		case 3:
			{
				object oWp_merc_exit = GetObjectByTag("wp_merc_exit", 0);
				AssignCommand(oSullustan, ClearAllActions());
				AssignCommand(oSullustan, ActionMoveToObject(oWp_merc_exit, 1, 1.0));
				AssignCommand(oSullustan, DelayCommand(5.0, DestroyObject(oSullustan, 0.0, 1, 0.0, 0)));
			}
			break;
		case 4:
			DelayCommand(0.5, AssignCommand(oSullustan, ActionPlayAnimation(18, 1.0, (-1.0))));
			break;
	}
}

#include "k_inc_generic"
#include "k_inc_fakecombat"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oNpc_kavar = GetObjectByTag("Kavar", 0);
	object oVa_sold_hvyThrone2 = GetObjectByTag("va_sold_hvyThrone2", 0);
	object object5 = GetObjectByTag("va_sold_hvyThrone2", 1);
	switch (nParam1) {
		case 0:
			{
				object oWp_meditation_pc = GetObjectByTag("wp_meditation_pc", 0);
				if ((!GetIsObjectValid(oNpc_kavar))) {
				oNpc_kavar = CreateObject(1, "npc_kavar", GetLocation(oWp_meditation_pc), 0);
				}
				SetLocalBoolean(oNpc_kavar, 40, 0);
				FAI_EnableFakeMode(oNpc_kavar, 2);
				FAI_EnableFakeMode(oVa_sold_hvyThrone2, 4);
				FAI_EnableFakeMode(object5, 4);
				AssignCommand(oNpc_kavar, ClearAllActions());
				AssignCommand(oNpc_kavar, ActionJumpToLocation(GetLocation(oWp_meditation_pc)));
				AssignCommand(oNpc_kavar, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_kavar_fight1", 0)), 1));
				AssignCommand(oVa_sold_hvyThrone2, ClearAllActions());
				AssignCommand(oVa_sold_hvyThrone2, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_throne_kavar1", 0)), 1));
				DelayCommand(7.0, AssignCommand(oVa_sold_hvyThrone2, ActionDoCommand(CreatureFlourishWeapon(oVa_sold_hvyThrone2))));
				AssignCommand(object5, ClearAllActions());
				AssignCommand(object5, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_throne_kavar2", 0)), 1));
				DelayCommand(7.0, AssignCommand(object5, ActionDoCommand(CreatureFlourishWeapon(object5))));
				DelayCommand(5.0, SetLightsaberPowered(oNpc_kavar, 1, 1, 1));
				SetCreatureAILevel(oNpc_kavar, 3);
				SetCreatureAILevel(oVa_sold_hvyThrone2, 3);
				SetCreatureAILevel(object5, 3);
			}
			break;
		case 1:
			AssignCommand(oNpc_kavar, ActionDoCommand(FAI_PerformFakeTalent(oNpc_kavar, oVa_sold_hvyThrone2, TalentFeat(91), 1)));
			AssignCommand(oNpc_kavar, ActionDoCommand(FAI_PerformFakeTalent(oNpc_kavar, object5, TalentFeat(83), 1)));
			break;
		case 2:
			FAI_DisableFakeMode(oNpc_kavar, 2);
			AssignCommand(oNpc_kavar, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_end_kavar", 0)), 0));
			SetMinOneHP(oNpc_kavar, 1);
			break;
	}
}

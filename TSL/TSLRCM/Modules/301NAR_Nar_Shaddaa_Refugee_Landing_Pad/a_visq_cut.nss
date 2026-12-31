#include "k_inc_glob_party"

void JumpPartyMember(int intParam1) {
	string string1 = GetNPCTag(intParam1);
	string string3 = ("WP_move_" + string1);
	object oTarget = GetObjectByTag(string1, 0);
	if (!GetIsObjectValid(oTarget)) {
		oTarget = SpawnIndividualPartyMember(intParam1, string3);
		return;
	}
	AssignCommand(oTarget, ClearAllActions());
	AssignCommand(oTarget, ActionJumpToLocation(GetLocation(GetObjectByTag(string3, 0))));
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
			break;
		case 2:
			break;
		case 3:
			break;
		case 4:
			break;
		case 5:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			{
				object oPC = GetFirstPC();
				AssignCommand(oPC, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_move_player", 0))));
				JumpPartyMember(0);
				JumpPartyMember(6);
				JumpPartyMember(9);
				JumpPartyMember(1);
				JumpPartyMember(11);
				JumpPartyMember(4);
				JumpPartyMember(2);
				object object4 = SpawnAvailableNPC(5, GetLocation(GetObjectByTag("WP_move_mira", 0)));
			}
			break;
		case 6:
			{
				object object7 = SpawnAvailableNPC(8, GetLocation(GetObjectByTag("WP_spawn_sc21", 0)));
				object oG_thug004 = CreateObject(1, "g_thug004", GetLocation(GetObjectByTag("WP_spawn_visquis", 0)), 0);
				SetGlobalFadeIn(0.5, 1.0, 0.0, 0.0, 0.0);
			}
			break;
		case 7:
			{
				object oC_drdastro003 = CreateObject(1, "c_drdastro003", GetLocation(GetObjectByTag("WP_spawn_sc21", 0)), 0);
				object object16 = CreateObject(1, "g_thug004", GetLocation(GetObjectByTag("WP_spawn_visquis", 0)), 0);
				SetGlobalFadeIn(0.5, 1.0, 0.0, 0.0, 0.0);
			}
			break;
		case 8:
			{
				object oAtton = GetObjectByTag("Atton", 0);
				object oVisquis = GetObjectByTag("Visquis", 0);
				AssignCommand(oAtton, SetFacingPoint(GetPositionFromLocation(GetLocation(oVisquis))));
			}
		case 9:
			break;
		case 10:
			break;
		case 11:
			break;
		case 12:
			break;
		case 13:
			{
				object oVisquis = GetObjectByTag("Visquis", 0);
				if (GetIsObjectValid(oVisquis)) {
					DestroyObject(oVisquis, 0.0, 0, 0.0, 0);
				}
				object oSc21 = GetObjectByTag("sc21", 0);
				if (GetIsObjectValid(oSc21)) {
					AssignCommand(oSc21, ClearAllActions());
					AssignCommand(oSc21, ActionForceMoveToLocation(GetLocation(GetObjectByTag("WP_sc21_leave", 0)), 1, 30.0));
					DelayCommand(2.0, DestroyObject(oSc21, 0.0, 0, 0.0, 0));
				}
			}
			break;
		case 20:
			break;
	}
}

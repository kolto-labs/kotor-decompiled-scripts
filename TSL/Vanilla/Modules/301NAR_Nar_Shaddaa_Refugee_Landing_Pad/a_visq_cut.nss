#include "k_inc_glob_party"

object SpawnPartyMemberAtWaypoint(int nNPC, string sWaypoint) {
	string sSpawnTag;
	if ((sWaypoint == "WP_gspawn_")) {
		string sMemberTag = GetNPCTag(nNPC);
		if ((sMemberTag == "ERROR")) {
			return OBJECT_INVALID;
		}
		sSpawnTag = (sWaypoint + sMemberTag);
	}
	else {
		sSpawnTag = sWaypoint;
	}
	object oWaypoint = GetObjectByTag(sSpawnTag, 0);
	object oMember;
	if (GetIsObjectValid(oWaypoint)) {
		oMember = SpawnAvailableNPC(nNPC, GetLocation(oWaypoint));
		if (GetIsObjectValid(oMember)) {
			SetCreatureAILevel(oMember, 3);
			return oMember;
		}
	}
	return OBJECT_INVALID;
}

void StagePartyMember(int nNPC) {
	string sMemberTag = GetNPCTag(nNPC);
	string sWaypoint = ("WP_move_" + sMemberTag);
	object oMember = GetObjectByTag(sMemberTag, 0);
	if ((!GetIsObjectValid(oMember))) {
		oMember = SpawnPartyMemberAtWaypoint(nNPC, sWaypoint);
		return;
	}
	AssignCommand(oMember, ClearAllActions());
	AssignCommand(oMember, ActionJumpToLocation(GetLocation(GetObjectByTag(sWaypoint, 0))));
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
			SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			{
				object oPC = GetFirstPC();
				AssignCommand(oPC, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_move_player", 0))));
				StagePartyMember(0);
				StagePartyMember(6);
				StagePartyMember(9);
				StagePartyMember(1);
				StagePartyMember(11);
				StagePartyMember(4);
			}
			break;
		case 6:
			{
				object oG_thug004 = CreateObject(1, "g_thug004", GetLocation(GetObjectByTag("WP_spawn_visquis", 0)), 0);
				SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
			}
			break;
		case 7:
			{
				object oC_drd_astro003 = CreateObject(1, "c_drd_astro003", GetLocation(GetObjectByTag("WP_spawn_sc21", 0)), 0);
				object object10 = CreateObject(1, "g_thug004", GetLocation(GetObjectByTag("WP_spawn_visquis", 0)), 0);
				SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
			}
			break;
		case 8:
			break;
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
				object oVisquis = GetObjectByTag("visquis", 0);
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

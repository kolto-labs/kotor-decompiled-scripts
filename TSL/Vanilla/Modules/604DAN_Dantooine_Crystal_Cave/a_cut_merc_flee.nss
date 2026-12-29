#include "k_inc_generic"
#include "k_inc_fab"

// Prototypes
void sub3(object objectParam1, object objectParam2);

void sub3(object objectParam1, object objectParam2) {
	AssignCommand(objectParam1, ClearAllActions());
	SetCommandable(1, objectParam1);
	DelayCommand(0.5, AssignCommand(objectParam1, ActionDoCommand(CutsceneAttack(objectParam2, 283, 3, ((GetMaxHitPoints(objectParam2) / 2) + 1)))));
}

void main() {
	int nParam1 = GetScriptParameter(1);
	object oG_merc_pat = GetObjectByTag("g_merc_pat", 0);
	location lLoc = GetLocation(GetObjectByTag("wp_kin_ambush", 0));
	switch (nParam1) {
		case 0:
			AurPostString("case 0: merc makes his escape", 5, 5, 5.0);
			FAB_Spawn("g_kinrath005", 0);
			FAB_Spawn("g_kinrath005", 1);
			CreateObject(1, "g_merc_dummy", lLoc, 0);
			AssignCommand(oG_merc_pat, ClearAllActions());
			AssignCommand(oG_merc_pat, GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_DEACTIVATE, 1));
			AssignCommand(oG_merc_pat, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			AssignCommand(oG_merc_pat, ActionMoveToLocation(lLoc, 1));
			break;
		case 1:
			AurPostString("case 1: jump merc to ambush pos", 5, 6, 5.0);
			{
				object oInvisible = GetObjectByTag("Invisible", 0);
				AssignCommand(oG_merc_pat, ClearAllActions());
				AssignCommand(oG_merc_pat, ActionJumpToLocation(GetLocation(GetObjectByTag("From_601", 0))));
				object oG_merc_dummy = GetObjectByTag("g_merc_dummy", 0);
				AssignCommand(oG_merc_dummy, ActionPlayAnimation(18, 1.0, 4.0));
			}
			break;
		case 2:
			AurPostString("case 2: kill merc", 5, 7, 5.0);
			{
				object oG_kin_assassin = GetObjectByTag("g_kin_assassin", 0);
				object oTarget = GetObjectByTag("g_kin_assassin", 1);
				object oTarget2 = GetObjectByTag("g_merc_dummy", 0);
				ChangeToStandardFaction(oTarget2, 2);
				sub3(oG_kin_assassin, oTarget2);
				sub3(oTarget, oTarget2);
				DestroyObject(oG_merc_pat, 4.0, 1, 0.0, 0);
			}
			break;
	}
}

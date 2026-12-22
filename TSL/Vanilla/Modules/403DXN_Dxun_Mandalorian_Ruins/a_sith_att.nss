#include "k_inc_generic"

// Prototypes
object SpawnAssassinAtWaypoint(string intParam1, int intParam2);
void PlaySpawnEffect(object intParam1);
void SpawnAssassinAtLocation(location intParam1);

object SpawnAssassinAtWaypoint(string intParam1, int intParam2) {
	string string1;
	if (intParam2 == 0) {
		string1 = "sp_" + intParam1;
	}
	else {
		string1 = "sp_" + intParam1 + IntToString(intParam2);
	}
	return CreateObject(1, intParam1, GetLocation(GetObjectByTag(string1, 0)), 0);
}

void PlaySpawnEffect(object intParam1) {
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(intParam1), 0.0);
}

void SpawnAssassinAtLocation(location intParam1) {
	CreateObject(1, "sith_ass_403", intParam1, 0);
}

void main() {
	int nScene = GetScriptParameter(1);
	int nAssassin;
	object oWaypoint;
	object oActor;
	object oSceneActor = GetObjectByTag("zuka", 0);
	switch(nScene) {
		case 0:
			SetLocalBoolean(oSceneActor, 45, 1);
			SetGlobalFadeIn(0.0, 0.0, 0.0, 0.0, 0.0);
			oWaypoint = GetObjectByTag("wp_sith_zuka1", 0);
			AssignCommand(oSceneActor, ClearAllActions());
			ActionWait(0.300000011920929);
			ActionDoCommand(AssignCommand(oSceneActor, ActionJumpToObject(oWaypoint, 1)));
			oWaypoint = GetObjectByTag("wp_sith_zuka2", 0);
			ActionDoCommand(AssignCommand(oSceneActor, ActionMoveToObject(oWaypoint, 0, 1.0)));
			SetLockHeadFollowInDialog(oSceneActor, 1);
			SetLockOrientationInDialog(oSceneActor, 1);
			oWaypoint = GetObjectByTag("wp_sith_pc", 0);
			AssignCommand(GetFirstPC(), ActionJumpToObject(oWaypoint, 1));
			SetLocalNumber(GetArea(GetFirstPC()), 25, 4);
			break;
		case 1:
			AssignCommand(oSceneActor, ClearAllActions());
			ActionWait(0.300000011920929);
			ActionDoCommand(AssignCommand(oSceneActor, ActionPlayAnimation(102, 1.0, 0.0)));
			ActionWait(1.0);
			oWaypoint = GetObjectByTag("wp_sith_zuka2", 0);
			ActionDoCommand(AssignCommand(oSceneActor, ActionMoveToObject(oWaypoint, 0, 1.0)));
			ActionDoCommand(AssignCommand(oSceneActor, ActionPlayAnimation(101, 1.0, 1.0)));
			break;
		case 2:
			oActor = SpawnAssassinAtWaypoint("sith_ass_403", 0);
			ActionDoCommand(DelayCommand(1.0, PlaySpawnEffect(GetObjectByTag("sp_sith_ass_403", 0))));
			DelayCommand(1.0, ApplyEffectToObject(2, EffectDeath(0, 1, 0), oActor, 0.0));
			oActor = GetFirstObjectInArea(OBJECT_INVALID, 1);
			while (GetIsObjectValid(oActor)) {
				ChangeToStandardFaction(oActor, 2);
				oActor = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			ChangeToStandardFaction(GetObjectByTag("g_mandalore", 0), 5);
			break;
		case 3:
			SpawnAssassinAtWaypoint("sith_ass_403", 1);
			SpawnAssassinAtWaypoint("sith_ass_403", 2);
			SpawnAssassinAtWaypoint("sith_ass_403", 3);
			oWaypoint = GetObjectByTag("wp_sith_kreia", 0);
			AssignCommand(GetObjectByTag("kreia", 0), ClearAllActions());
			AssignCommand(GetObjectByTag("kreia", 0), ActionJumpToObject(oWaypoint, 1));
			oSceneActor = GetObjectByTag("g_mandalore", 0);
			AssignCommand(oSceneActor, ClearAllActions());
			AssignCommand(oSceneActor, ActionJumpToObject(GetObjectByTag("wp_end_mand", 0), 1));
			break;
		case 4:
			nAssassin = 4;
			while (nAssassin <= 6) {
				SpawnAssassinAtWaypoint("sith_ass_403", nAssassin);
				nAssassin++;
			}
			SetGlobalNumber("403DXN_Sith_Attack", 1);
			SetLockHeadFollowInDialog(oSceneActor, 0);
			SetLockOrientationInDialog(oSceneActor, 0);
			SetLocalBoolean(oSceneActor, 45, 0);
			SignalEvent(GetArea(GetFirstPC()), EventUserDefined(4444));
			if (GetGlobalBoolean("403DXN_Kreia_Spawned")) {
				DestroyObject(GetObjectByTag("kreia", 0), 0.0, 1, 0.0, 0);
			}
			DelayCommand(1.0, ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF, 0));
			break;
		case 5:
			{
				object oNpc_kelborn = GetObjectByTag("npc_kelborn", 0);
				SetLocalBoolean(oNpc_kelborn, SW_FLAG_AI_OFF, 1);
				AssignCommand(oNpc_kelborn, ActionSurrenderToEnemies());
				CancelCombat(oNpc_kelborn);
				AssignCommand(oNpc_kelborn, ClearAllActions());
				ApplyEffectToObject(1, EffectVisualEffect(8001, 0), oNpc_kelborn, 2.0);
				DelayCommand(1.0, ApplyEffectToObject(2, EffectVisualEffect(8000, 0), oNpc_kelborn, 2.0));
				AssignCommand(oNpc_kelborn, ActionDoCommand(ChangeToStandardFaction(oNpc_kelborn, 5)));
				AssignCommand(oNpc_kelborn, ActionJumpToObject(GetObjectByTag("WP_SITH_KELBORN1", 0), 1));
				DelayCommand(3.0, AssignCommand(oNpc_kelborn, ActionForceMoveToObject(GetObjectByTag("WP_SITH_KELBORN2", 0), 1, 1.0, 30.0)));
			}
			break;
		case 6:
			{
				object object33 = GetObjectByTag("npc_kelborn", 0);
				ActionPauseConversation();
				object oSith_ass_404 = CreateObject(1, "sith_ass_404", GetLocation(GetObjectByTag("WP_SITHKEL_SPAWN1", 0)), 0);
				object object38 = CreateObject(1, "sith_ass_404", GetLocation(GetObjectByTag("WP_SITHKEL_SPAWN2", 0)), 0);
				DelayCommand(1.5, AssignCommand(oSith_ass_404, ActionPlayAnimation(30, 1.0, -1.0)));
				DelayCommand(2.0, AssignCommand(object38, ActionPlayAnimation(30, 1.0, -1.0)));
				DelayCommand(2.5, RemoveEffectByID(object33, 8000));
				DelayCommand(2.5, ApplyEffectToObject(1, EffectVisualEffect(8001, 0), object33, 5.0));
				DelayCommand(3.5, AssignCommand(object33, ClearAllEffects()));
				DelayCommand(3.5, AssignCommand(object33, ActionPlayAnimation(108, 1.0, 1.0)));
				DelayCommand(7.0, DestroyObject(oSith_ass_404, 0.0, 0, 0.0, 0));
				DelayCommand(7.0, DestroyObject(object38, 0.0, 0, 0.0, 0));
				DelayCommand(7.0, AssignCommand(object33, ActionDoCommand(ChangeToStandardFaction(object33, 2))));
				DelayCommand(7.0, ActionResumeConversation());
				DelayCommand(7.0, SetLocalBoolean(object33, SW_FLAG_AI_OFF, 0));
				SetGlobalNumber("403DXN_Sith_Attack", 2);
			}
			break;
		case 7:
			ActionPauseConversation();
			{
				object oKumus = GetObjectByTag("kumus", 0);
				CancelCombat(oKumus);
				SetLocalBoolean(oKumus, 87, 1);
				AssignCommand(oKumus, ActionJumpToObject(GetObjectByTag("WP_SITH_KUMUS1", 0), 1));
				AssignCommand(oKumus, ActionForceMoveToObject(GetObjectByTag("WP_SITH_KUMUS2", 0), 1, 1.0, 30.0));
				AssignCommand(oKumus, ActionDoCommand(SetLocalBoolean(oKumus, 87, 0)));
				DelayCommand(2.099999904632568, SpawnAssassinAtLocation(GetLocation(GetObjectByTag("WP_SITHKUM_SPAWN1", 0))));
				DelayCommand(2.099999904632568, SpawnAssassinAtLocation(GetLocation(GetObjectByTag("WP_SITHKUM_SPAWN2", 0))));
				DelayCommand(3.0, ActionResumeConversation());
				SetGlobalNumber("403DXN_Sith_Attack", 3);
			}
			break;
		case 8:
			{
				object oNpc_davrel = GetObjectByTag("npc_davrel", 0);
				CancelCombat(oNpc_davrel);
				AssignCommand(oNpc_davrel, ClearAllActions());
				AssignCommand(oNpc_davrel, ActionDoCommand(ChangeToStandardFaction(oNpc_davrel, 5)));
				AssignCommand(oNpc_davrel, ActionJumpToObject(GetObjectByTag("WP_SITH_DAVREL1", 0), 1));
				AssignCommand(oNpc_davrel, ActionMoveToObject(GetObjectByTag("WP_SITH_DAVREL2", 0), 1, 1.0));
			}
			break;
		case 9:
			{
				object oFirstPartyMember = GetPartyMemberByIndex(0);
				object oFirstCompanion = GetPartyMemberByIndex(1);
				object oSecondCompanion = GetPartyMemberByIndex(2);
				AssignCommand(oFirstPartyMember, ClearAllActions());
				AssignCommand(oFirstCompanion, ClearAllActions());
				AssignCommand(oSecondCompanion, ClearAllActions());
				AssignCommand(oFirstPartyMember, ActionJumpToObject(GetObjectByTag("wp_jump_pc", 0), 1));
				AssignCommand(oFirstCompanion, ActionJumpToObject(GetObjectByTag("wp_jump_party1", 0), 1));
				AssignCommand(oSecondCompanion, ActionJumpToObject(GetObjectByTag("wp_jump_party2", 0), 1));
				object oDavrel = GetObjectByTag("npc_davrel", 0);
				object oSpawnPoint = GetObjectByTag("sp_sith_ass_4037", 0);
				float fFacing = GetFacing(oSpawnPoint);
				nAssassin = 1;
				while (nAssassin < 5) {
					{
						vector vSpawn = GetPositionFromLocation(GetLocation(oSpawnPoint)) + Vector(2.599999904632568 * IntToFloat(nAssassin), 0.0, 0.0);
						DelayCommand(0.5, SpawnAssassinAtLocation(Location(vSpawn, fFacing)));
					}
					nAssassin++;
				}
				if (GetIsObjectValid(GetObjectByTag("npc_davrel", 0))) {
					DelayCommand(1.0, SpawnAssassinAtLocation(GetLocation(GetObjectByTag("WP_SITHDAV_SPAWN1", 0))));
					DelayCommand(1.0, SpawnAssassinAtLocation(GetLocation(GetObjectByTag("WP_SITHDAV_SPAWN2", 0))));
				}
				DelayCommand(1.0, AssignCommand(oDavrel, ActionDoCommand(ChangeToStandardFaction(oDavrel, 2))));
				SetGlobalNumber("403DXN_Sith_Attack", 4);
			}
			break;
		case 10:
			AssignCommand(GetFirstPC(), ActionSurrenderToEnemies());
			CancelCombat(GetFirstPC());
			break;
	}
}

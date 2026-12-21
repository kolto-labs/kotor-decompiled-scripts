#include "k_inc_generic"
#include "k_inc_utility"

void EndBastilaExecution() {
	StartNewModule("STUNT_50a", "", "50b", "", "", "", "", "");
}

void RemoveTemporaryLightsaber() {
	object oTemporaryLightsaber = GetItemPossessedBy(GetFirstPC(), "sta_temp_saber");
	if (GetIsObjectValid(oTemporaryLightsaber)) {
		DestroyObject(oTemporaryLightsaber, 0.0, 1, 0.0);
	}
}

void main() {
	SetGlobalBoolean("STA_BASTILA_DEAD", 1);
	object oPC = GetFirstPC();
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
	object oSta_bast_exe_jump1 = GetObjectByTag("sta_bast_exe_jump1", 0);
	object oSta_bast_exe_jump2 = GetObjectByTag("sta_bast_exe_jump2", 0);
	object oSta_way_bastwait = GetObjectByTag("sta_way_bastwait", 0);
	object oSta_bast_exe_move2 = GetObjectByTag("sta_bast_exe_move2", 0);
	int nAttackAnimation;
	float fFadeDelay;
	if (((GetItemInSlot(4, oPC) != OBJECT_INVALID) && (GetItemInSlot(5, oPC) != OBJECT_INVALID))) {
		nAttackAnimation = 205;
		fFadeDelay = 5.3900003;
	}
	else {
		if ((GetBaseItemType(GetItemInSlot(4, oPC)) == 9)) {
			nAttackAnimation = 164;
			fFadeDelay = 5.3500004;
		}
		else {
			nAttackAnimation = 122;
			fFadeDelay = 5.27;
		}
	}
	SetLockOrientationInDialog(oSta_bastila, 1);
	CancelCombat(oSta_bastila);
	UT_ActionPauseConversation(10.0);
	AssignCommand(oSta_bastila, JumpToLocation(GetLocation(oSta_way_bastwait)));
	SetLocked(oK45_door_bast2, 0);
	AssignCommand(oPC, ClearAllActions());
	DelayCommand(0.1, SetLightsaberPowered(oPC, 1, 0, 0));
	AssignCommand(oPC, JumpToLocation(GetLocation(oSta_bast_exe_jump2)));
	DelayCommand(0.2, AssignCommand(oSta_bastila, SetFacingPoint(GetPosition(GetObjectByTag("invis_facing_exe", 0)))));
	DelayCommand(2.0, AssignCommand(oSta_bastila, ClearAllActions()));
	DelayCommand(2.52, AssignCommand(oSta_bastila, ActionPlayAnimation(3, 1.0, 8.0)));
	DelayCommand(3.5, SetLightsaberPowered(oPC, 1, 1, 1));
	DelayCommand(3.9, AssignCommand(oSta_bastila, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1)));
	DelayCommand(4.0, SetDialogPlaceableCamera(34));
	DelayCommand(4.8, AssignCommand(oPC, CutsceneAttack(GetObjectByTag("sta_pc_attack", 0), nAttackAnimation, 1, 0)));
	DelayCommand(fFadeDelay, SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0));
	DelayCommand(7.9, DestroyObject(oSta_bastila, 0.0, 0, 0.0));
	DelayCommand(5.2, MusicBackgroundStop(GetArea(OBJECT_SELF)));
	DelayCommand(5.3, PlaySound("cb_ls_hithard2"));
	DelayCommand(6.5, PlaySound("bf_normal_metal"));
	DelayCommand(7.5, RemoveTemporaryLightsaber());
	DelayCommand(8.0, EndBastilaExecution());
}

#include "k_inc_generic"

// Prototypes
void sub1();

void sub1() {
	object oPC = GetFirstPC();
	SetFakeCombatState(oPC, 1);
	AssignCommand(oPC, ActionPlayAnimation(19, 1.0, (-1.0)));
}

void main() {
	int nParam1 = GetScriptParameter(1);
	object oDarthNihilus = GetObjectByTag("DarthNihilus", 0);
	object oPC = GetFirstPC();
	object oVisasMarr = GetObjectByTag("VisasMarr", 0);
	object oMand = GetObjectByTag("Mand", 0);
	switch (nParam1) {
		case 0:
			AssignCommand(oDarthNihilus, ActionDoCommand(SetFacing(0.0)));
			DelayCommand(2.0, AssignCommand(oDarthNihilus, ActionPlayAnimation(121, 1.0, 2.0)));
			DelayCommand(2.0, AssignCommand(oDarthNihilus, ActionWait(4.0)));
			DelayCommand(6.0, AssignCommand(oDarthNihilus, ActionMoveToLocation(GetLocation(GetObjectByTag("sp_nihilus", 0)), 0)));
			{
				effect effect1 = EffectCutSceneStunned();
				DelayCommand(2.1, ApplyEffectToObject(2, effect1, oPC, 0.0));
				DelayCommand(2.1, ApplyEffectToObject(2, effect1, oVisasMarr, 0.0));
				DelayCommand(2.1, ApplyEffectToObject(2, effect1, oMand, 0.0));
				SetLockOrientationInDialog(oPC, 1);
				SetLockOrientationInDialog(oDarthNihilus, 1);
			}
			break;
		case 1:
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(oPC, ClearAllEffects());
			AssignCommand(oVisasMarr, ClearAllActions());
			AssignCommand(oVisasMarr, ClearAllEffects());
			AssignCommand(oMand, ClearAllActions());
			AssignCommand(oMand, ClearAllEffects());
			DelayCommand(1.0, SetLightsaberPowered(oDarthNihilus, 1, 1, 1));
			DelayCommand(1.5, sub1());
			DelayCommand(1.6, CreatureFlourishWeapon(oPC));
			DelayCommand(1.6, CreatureFlourishWeapon(oVisasMarr));
			AssignCommand(oVisasMarr, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			AssignCommand(oMand, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			AssignCommand(oDarthNihilus, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			SetLockOrientationInDialog(oPC, 0);
			break;
		case 2:
			AssignCommand(oPC, ClearAllEffects());
			AssignCommand(oVisasMarr, ClearAllEffects());
			AssignCommand(oMand, ClearAllEffects());
			{
				effect efBeam = EffectBeam(2029, oDarthNihilus, 0, 0);
				effect efVisual = EffectVisualEffect(1009, 0);
				DelayCommand(2.0, ApplyEffectToObject(1, efVisual, oPC, 2.0));
				DelayCommand(2.0, ApplyEffectToObject(1, efBeam, oPC, 2.0));
				DelayCommand(2.0, AssignCommand(oDarthNihilus, ActionPlayAnimation(121, 1.0, 2.0)));
				DelayCommand(4.0, AssignCommand(oDarthNihilus, ClearAllActions()));
			}
			break;
		case 3:
			break;
		case 4:
			SetGlobalFadeIn(0.3, 1.5, 0.0, 0.0, 0.0);
			break;
		case 5:
			DelayCommand(0.6, SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0));
			break;
		case 6:
			AssignCommand(oPC, ClearAllEffects());
			AssignCommand(oMand, ClearAllEffects());
			DelayCommand(1.0, AssignCommand(oDarthNihilus, ActionMoveToLocation(GetLocation(GetObjectByTag("wp_nihilus", 0)), 0)));
			DelayCommand(1.0, AssignCommand(oDarthNihilus, ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("wp_nihilus", 0))))));
			break;
		case 7:
			AssignCommand(oDarthNihilus, ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("sp_nihilus", 0)))));
			break;
		case 8:
			AssignCommand(oDarthNihilus, ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("wp_nihilus", 0)))));
			AssignCommand(oVisasMarr, ClearAllEffects());
			DelayCommand(2.0, AssignCommand(oDarthNihilus, ActionPlayAnimation(121, 1.0, 2.0)));
			{
				effect efPush = EffectForcePushTargeted(GetLocation(oDarthNihilus), 0);
				DelayCommand(2.0, ApplyEffectToObject(0, efPush, oVisasMarr, 0.0));
				DelayCommand(4.0, AssignCommand(oDarthNihilus, ActionDoCommand(SetFacing(GetFacing(GetObjectByTag("wp_nihilus", 0))))));
			}
			break;
		case 9:
			AssignCommand(oPC, ClearAllEffects());
			AssignCommand(oVisasMarr, ClearAllEffects());
			AssignCommand(oMand, ClearAllEffects());
			break;
		case 10:
			DelayCommand(1.0, AssignCommand(oVisasMarr, ActionDoCommand(SetFacing(270.0))));
			DelayCommand(1.0, AssignCommand(oPC, ActionDoCommand(SetFacing(90.0))));
			DelayCommand(2.0, CreatureFlourishWeapon(oPC));
			DelayCommand(2.0, CreatureFlourishWeapon(oVisasMarr));
			DelayCommand(2.0, SetLightsaberPowered(oPC, 1, 1, 1));
			DelayCommand(1.4, SetLightsaberPowered(oVisasMarr, 1, 1, 1));
			AssignCommand(oVisasMarr, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			AssignCommand(oMand, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			AssignCommand(oDarthNihilus, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			SetLockOrientationInDialog(oPC, 0);
			break;
		case 11:
			SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0);
			break;
		case 12:
			{
				int nMaxHP = GetMaxHitPoints(OBJECT_SELF);
				float float5 = (IntToFloat(nMaxHP) * 0.2);
				int int5 = FloatToInt(float5);
				effect efDamage = EffectDamage((GetCurrentHitPoints(OBJECT_SELF) - int5), 8, 0);
				if ((int5 < GetCurrentHitPoints(OBJECT_SELF)) && (GetCurrentHitPoints(OBJECT_SELF) > 20)) {
					ApplyEffectToObject(0, efDamage, oDarthNihilus, 0.0);
				}
			}
			break;
		case 13:
			{
				effect efStun = EffectStunned();
				ApplyEffectToObject(1, efStun, oDarthNihilus, 8.0);
			}
			break;
		case 14:
			AssignCommand(oVisasMarr, ClearAllActions());
			ChangeToStandardFaction(oVisasMarr, 5);
			RemovePartyMember(9);
			SetLightsaberPowered(oVisasMarr, 1, 0, 1);
			SetNPCSelectability(9, 0);
			SetOrientOnClick(oVisasMarr, 0);
			SetMinOneHP(oVisasMarr, 1);
			{
				effect effect13 = EffectDamage(GetMaxHitPoints(oVisasMarr), 8, 0);
				ApplyEffectToObject(2, effect13, oVisasMarr, 0.0);
			}
			break;
		case 15:
			DelayCommand(3.4, SetGlobalFadeOut(0.1, 0.5, 0.0, 0.0, 0.0));
			DelayCommand(1.0, SetDialogPlaceableCamera(10));
			DelayCommand(2.6, SetLightsaberPowered(oVisasMarr, 1, 0, 1));
			break;
		case 16:
			AssignCommand(oPC, ClearAllEffects());
			AssignCommand(oMand, ClearAllEffects());
			DelayCommand(1.0, SetLightsaberPowered(oDarthNihilus, 1, 1, 1));
			DelayCommand(1.5, sub1());
			DelayCommand(1.6, CreatureFlourishWeapon(oPC));
			if (GetGlobalNumber("852NIH_VisasSacrifice") != 1) {
				AssignCommand(oVisasMarr, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
				AssignCommand(oVisasMarr, ClearAllEffects());
			}
			else {
				AssignCommand(oVisasMarr, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
				DelayCommand(3.1, AssignCommand(oVisasMarr, ActionPlayAnimation(26, 1.0, (-1.0))));
				AurPostString("Visas Is Dead...", 5, 5, 5.0);
			}
			AssignCommand(oMand, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			AssignCommand(oDarthNihilus, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
			ChangeToStandardFaction(oDarthNihilus, 5);
			SetLockOrientationInDialog(oPC, 0);
			break;
		case 17:
			DelayCommand(1.0, SetLightsaberPowered(oPC, 1, 0, 1));
			DelayCommand(1.0, SetLightsaberPowered(oDarthNihilus, 1, 0, 1));
			break;
		case 18:
			AssignCommand(oVisasMarr, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			AssignCommand(oMand, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			AssignCommand(oDarthNihilus, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			SetGlobalFadeIn(3.0, 2.0, 0.0, 0.0, 0.0);
			AssignCommand(oMand, ClearAllEffects());
			AssignCommand(oMand, ClearAllActions());
			DelayCommand(1.0, AssignCommand(oMand, ActionJumpToObject(GetObjectByTag("sp_mand", 0), 1)));
			AssignCommand(oVisasMarr, ClearAllEffects());
			AssignCommand(oVisasMarr, ClearAllActions());
			DelayCommand(1.0, AssignCommand(oVisasMarr, ActionJumpToObject(GetObjectByTag("sp_visas", 0), 1)));
			AssignCommand(GetFirstPC(), ClearAllEffects());
			AssignCommand(GetFirstPC(), ClearAllActions());
			DelayCommand(1.0, AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("wp_pc", 0), 1)));
			DelayCommand(1.0, AssignCommand(oDarthNihilus, ActionJumpToLocation(GetLocation(GetObjectByTag("sp_nihilus", 0)))));
			DelayCommand(1.0, AssignCommand(oDarthNihilus, SetFacing(270.0)));
			SetLockOrientationInDialog(oDarthNihilus, 1);
			SetLocalBoolean(OBJECT_SELF, 51, 1);
			break;
		case 19:
			AssignCommand(oVisasMarr, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			AssignCommand(oMand, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			AssignCommand(oDarthNihilus, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
			DelayCommand(0.4, AssignCommand(GetFirstPC(), ActionMoveToLocation(GetLocation(GetObjectByTag("wp_pc", 0)), 0)));
			DelayCommand(0.4, AssignCommand(oVisasMarr, ClearAllActions()));
			DelayCommand(0.4, AssignCommand(oVisasMarr, ActionForceMoveToLocation(GetLocation(GetObjectByTag("wp_visas", 0)), 0, 30.0)));
			DelayCommand(0.4, AssignCommand(oMand, ActionMoveToObject(GetObjectByTag("wp_mand", 0), 0, 1.0)));
			ExecuteScript("a_sealbridge", OBJECT_SELF, 0xFFFFFFFF);
			break;
		case 20:
			SetLightsaberPowered(oVisasMarr, 1, 1, 1);
			break;
		case 21:
			break;
	}
}

#include "k_inc_generic"
#include "k_inc_exec"

// Prototypes
int GetThroneCombatVisual();
void StageHeavyTrooperCombat(int nExchanges, int bSideWithVaklu);
void StageRifleTrooperCombat(int nExchanges, int bSideWithVaklu);
int ChooseAttackAnimation(int bHeavyWeapon);
int RollSceneAttackResult();
void QueueCombatExchange(object oFirstCombatant, object oSecondCombatant, int nExchanges, int bHeavyWeapon);
object SpawnActorAtPos(string sTemplate, float fX, float fY, float fFacing);
object SpawnThroneActor(string sTemplate, int nSpawnPoint);

int GetThroneCombatVisual() {
	int nVisualEffect = 9000;
	if (GetHasFeat(138, GetFirstPC())) {
		nVisualEffect = 9000;
	}
	if (GetHasFeat(139, GetFirstPC())) {
		nVisualEffect = 9001;
	}
	if (GetHasFeat(140, GetFirstPC())) {
		nVisualEffect = 9002;
	}
	return nVisualEffect;
}

void StageHeavyTrooperCombat(int nExchanges, int bSideWithVaklu) {
	int nTrooper = 0;
	nTrooper = 0;
	while ((nTrooper < 4)) {
		{
			object oRoyalHeavyTrooper = GetObjectByTag("ro_sold_hvyThrone", nTrooper);
			object oVakluHeavyTrooper = GetObjectByTag("va_sold_hvyThrone", nTrooper);
			if (bSideWithVaklu) {
				QueueCombatExchange(oVakluHeavyTrooper, oRoyalHeavyTrooper, nExchanges, 1);
			}
			else {
				QueueCombatExchange(oRoyalHeavyTrooper, oVakluHeavyTrooper, nExchanges, 1);
			}
		}
		(nTrooper++);
	}
}

void StageRifleTrooperCombat(int nExchanges, int bSideWithVaklu) {
	int nTrooper = 0;
	nTrooper = 0;
	while ((nTrooper < 4)) {
		{
			object oRoyalRifleTrooper = GetObjectByTag("ro_sold_gunThrone", nTrooper);
			object oVakluRifleTrooper = GetObjectByTag("va_sold_gunThrone", nTrooper);
			if (bSideWithVaklu) {
				QueueCombatExchange(oVakluRifleTrooper, oRoyalRifleTrooper, nExchanges, 0);
			}
			else {
				QueueCombatExchange(oRoyalRifleTrooper, oVakluRifleTrooper, nExchanges, 0);
			}
		}
		(nTrooper++);
	}
}

int ChooseAttackAnimation(int bHeavyWeapon) {
	if (bHeavyWeapon) {
		return (Random(4) + 94);
	}
	return (Random(4) + 217);
}

int RollSceneAttackResult() {
	int nAttackResult = (Random(5) + 1);
	if ((nAttackResult == 5)) {
		nAttackResult = 8;
	}
	return nAttackResult;
}

void QueueCombatExchange(object oFirstCombatant, object oSecondCombatant, int nExchanges, int bHeavyWeapon) {
	int nExchange;
	float fDelay = 0.5;
	nExchange = 0;
	while ((nExchange < nExchanges)) {
		DelayCommand(fDelay, AssignCommand(oFirstCombatant, ActionDoCommand(CutsceneAttack(oSecondCombatant, ChooseAttackAnimation(bHeavyWeapon), RollSceneAttackResult(), d6(1)))));
		DelayCommand((fDelay + 1.5), AssignCommand(oSecondCombatant, ActionDoCommand(CutsceneAttack(oFirstCombatant, ChooseAttackAnimation(bHeavyWeapon), RollSceneAttackResult(), d6(1)))));
		fDelay = (fDelay + 3.0);
		(nExchange++);
	}
}

object SpawnActorAtPos(string sTemplate, float fX, float fY, float fFacing) {
	location loc = Location(Vector(fX, fY, 0.0), fFacing);
	return CreateObject(1, sTemplate, loc, 0);
}

object SpawnThroneActor(string sTemplate, int nSpawnPoint) {
	string sWaypoint;
	if ((nSpawnPoint == 0)) {
		sWaypoint = ("sp_" + sTemplate);
	}
	else {
		sWaypoint = (("sp_" + sTemplate) + IntToString(nSpawnPoint));
	}
	return CreateObject(1, sTemplate, GetLocation(GetObjectByTag(sWaypoint, 0)), 0);
}

void main() {
	int nScene = GetScriptParameter(1);
	int bSideWithVaklu = GetGlobalNumber("500OND_DarkSide_Iziz");
	switch (nScene) {
		case 0:
			if (bSideWithVaklu) {
				int nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oVakluRifleTrooper = CreateObject(1, "va_sold_gun002", GetLocation(GetObjectByTag(("sp_throneout" + IntToString((nTrooper + 1))), 0)), 0);
						AssignCommand(oVakluRifleTrooper, ActionForceMoveToObject(GetWaypointByTag(("wp_thronestorm" + IntToString((nTrooper + 1)))), 1, 1.0, 30.0));
						SetCommandable(1, oVakluRifleTrooper);
						SetLocalBoolean(oVakluRifleTrooper, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oVakluRifleTrooper, 2);
					}
					(nTrooper++);
				}
				nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oRoyalRifleTrooper = CreateObject(1, "ro_sold_gun001", GetLocation(GetObjectByTag(("sp_throner" + IntToString((nTrooper + 1))), 0)), 0);
						SetCommandable(1, oRoyalRifleTrooper);
						SetLocalBoolean(oRoyalRifleTrooper, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oRoyalRifleTrooper, 4);
					}
					(nTrooper++);
				}
				nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oRoyalHeavyTrooper = CreateObject(1, "ro_sold_hvy001", GetLocation(GetObjectByTag(("sp_thronem" + IntToString((nTrooper + 1))), 0)), 0);
						SetCommandable(1, oRoyalHeavyTrooper);
						SetLocalBoolean(oRoyalHeavyTrooper, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oRoyalHeavyTrooper, 4);
						SetCreatureAILevel(oRoyalHeavyTrooper, 3);
					}
					(nTrooper++);
				}
			}
			else {
				CreateObject(1, "va_speaker_005", GetLocation(GetObjectByTag("sp_throne_kavar1", 0)), 0);
				CreateObject(1, "va_speaker_005", GetLocation(GetObjectByTag("sp_throne_kavar2", 0)), 0);
				SpawnThroneActor("vaklu_captain001", 1);
				SpawnThroneActor("vaklu_captain001", 2);
				SpawnThroneActor("vaklu_captain001", 3);
				SpawnThroneActor("vaklu_captain001", 4);
				int nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oRoyalRifleTrooper = CreateObject(1, "ro_sold_gun001", GetLocation(GetObjectByTag(("sp_throneout" + IntToString((nTrooper + 1))), 0)), 0);
						AssignCommand(oRoyalRifleTrooper, ActionForceMoveToObject(GetObjectByTag(("wp_thronestorm" + IntToString((nTrooper + 1))), 0), 1, 1.0, 30.0));
						SetCommandable(1, oRoyalRifleTrooper);
						SetLocalBoolean(oRoyalRifleTrooper, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oRoyalRifleTrooper, 2);
					}
					(nTrooper++);
				}
				nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oVakluRifleTrooper = CreateObject(1, "va_sold_gun002", GetLocation(GetObjectByTag(("sp_throner" + IntToString((nTrooper + 1))), 0)), 0);
						SetCommandable(1, oVakluRifleTrooper);
						SetLocalBoolean(oVakluRifleTrooper, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oVakluRifleTrooper, 4);
					}
					(nTrooper++);
				}
				nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oVakluReinforcement = CreateObject(1, "va_speaker_004", GetLocation(GetObjectByTag(("sp_thronem" + IntToString((nTrooper + 1))), 0)), 0);
						SetCommandable(1, oVakluReinforcement);
						SetLocalBoolean(oVakluReinforcement, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oVakluReinforcement, 4);
						SetCreatureAILevel(oVakluReinforcement, 3);
					}
					(nTrooper++);
				}
			}
			{
				object oTalia = GetObjectByTag("talia", 0);
				if (bSideWithVaklu) {
					SetCommandable(1, oTalia);
					SetLocalBoolean(oTalia, SW_FLAG_AI_OFF, 1);
					ChangeToStandardFaction(oTalia, 22);
					object oCalo = SpawnActorAtPos("n_calonord001", 0.0, 122.5, 90.0);
					DelayCommand(2.0, SetCommandable(1, oCalo));
					DelayCommand(2.0, SetLocalBoolean(oCalo, SW_FLAG_AI_OFF, 1));
					DelayCommand(2.0, ChangeToStandardFaction(oCalo, 22));
					DelayCommand(2.0, AssignCommand(oCalo, ActionPlayAnimation(114, 0.5, 0.0)));
				}
				else {
					object oVaklu = GetObjectByTag("vaklu", 0);
					SetCommandable(1, oTalia);
					SetLocalBoolean(oTalia, SW_FLAG_AI_OFF, 1);
					ChangeToStandardFaction(oTalia, 22);
					SetCommandable(1, oVaklu);
					SetLocalBoolean(oVaklu, SW_FLAG_AI_OFF, 1);
					ChangeToStandardFaction(oVaklu, 22);
					QueueCombatExchange(oTalia, oVaklu, 2, 1);
				}
			}
			break;
		case 1:
			if (bSideWithVaklu) {
				int nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oVakluReinforcement = CreateObject(1, "va_speaker_004", GetLocation(GetObjectByTag(("sp_throneout" + IntToString((nTrooper + 1))), 0)), 0);
						DelayCommand(1.0, AssignCommand(oVakluReinforcement, ActionForceMoveToObject(GetObjectByTag((("wp_thronestorm" + IntToString((nTrooper + 1))) + "a"), 0), 1, 1.0, 30.0)));
						SetCommandable(1, oVakluReinforcement);
						SetLocalBoolean(oVakluReinforcement, SW_FLAG_AI_OFF, 1);
						ChangeToStandardFaction(oVakluReinforcement, 2);
						SetCreatureAILevel(oVakluReinforcement, 3);
					}
					(nTrooper++);
				}
			}
			else {
				int nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oRoyalReinforcement = CreateObject(1, "ro_sold_hvy001", GetLocation(GetWaypointByTag(("sp_throneout" + IntToString((nTrooper + 1))))), 0);
						DelayCommand(1.0, AssignCommand(oRoyalReinforcement, ActionForceMoveToObject(GetWaypointByTag((("wp_thronestorm" + IntToString((nTrooper + 1))) + "a")), 1, 1.0, 30.0)));
						ChangeToStandardFaction(oRoyalReinforcement, 2);
						SetLocalBoolean(oRoyalReinforcement, SW_FLAG_AI_OFF, 1);
						SetCommandable(1, oRoyalReinforcement);
						SetCreatureAILevel(oRoyalReinforcement, 3);
					}
					(nTrooper++);
				}
			}
			StageRifleTrooperCombat(6, bSideWithVaklu);
			if (bSideWithVaklu) {
				object oVaklu = GetObjectByTag("vaklu", 0);
				object oTalia = GetObjectByTag("talia", 0);
				location locTarget = Location(Vector(0.0, 148.0, 0.0), 90.0);
				AssignCommand(oVaklu, ActionForceMoveToLocation(locTarget, 0, 30.0));
				AssignCommand(oTalia, SetFacing(180.0));
			}
			else {
				QueueCombatExchange(GetObjectByTag("talia", 0), GetObjectByTag("vaklu", 0), 4, 1);
			}
			break;
		case 2:
			StageRifleTrooperCombat(6, bSideWithVaklu);
			StageHeavyTrooperCombat(6, bSideWithVaklu);
			if (bSideWithVaklu) {
				AssignCommand(GetObjectByTag("talia", 0), SetFacing(180.0));
			}
			else {
				QueueCombatExchange(GetObjectByTag("talia", 0), GetObjectByTag("vaklu", 0), 3, 1);
			}
			break;
		case 3:
			{
				object oPC = GetFirstPC();
				object oFirstCompanion = GetNextPC();
				object oSecondCompanion = GetNextPC();
				AssignCommand(oPC, ActionJumpToObject(GetObjectByTag("wp_meditation_pc", 0), 1));
				AssignCommand(oFirstCompanion, ClearAllActions());
				AssignCommand(oSecondCompanion, ClearAllActions());
				AssignCommand(oFirstCompanion, ActionJumpToObject(GetObjectByTag("wp_meditate_cnpc1", 0), 1));
				AssignCommand(oSecondCompanion, ActionJumpToObject(GetObjectByTag("wp_meditate_cnpc2", 0), 1));
				AssignCommand(oPC, ActionMoveToObject(GetObjectByTag("wp_meditation_pc1", 0), 0, 1.0));
				SetLockOrientationInDialog(oPC, 1);
			}
			break;
		case 4:
			{
				object oPC = GetFirstPC();
				object oFirstCompanion = GetNextPC();
				object oSecondCompanion = GetNextPC();
				AssignCommand(oPC, ActionPlayAnimation(35, 1.0, (-1.0)));
				DelayCommand(1.0, ApplyEffectToObject(0, EffectVisualEffect(GetThroneCombatVisual(), 0), oPC, 0.0));
				DelayCommand(1.0, ApplyEffectToObject(0, EffectVisualEffect(GetThroneCombatVisual(), 0), oFirstCompanion, 0.0));
				DelayCommand(1.0, ApplyEffectToObject(0, EffectVisualEffect(GetThroneCombatVisual(), 0), oSecondCompanion, 0.0));
				SetLockOrientationInDialog(oPC, 0);
			}
			break;
		case 5:
			{
				int nVisualEffect = GetThroneCombatVisual();
				int nLethalAttacks = ((nVisualEffect - 9000) + 2);
				if (bSideWithVaklu) {
					StageRifleTrooperCombat(6, bSideWithVaklu);
					StageHeavyTrooperCombat(1, bSideWithVaklu);
				int nTrooper = 0;
				nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oVakluHeavyTrooper = GetObjectByTag("va_sold_hvyThrone", nTrooper);
						object oVakluRifleTrooper = GetObjectByTag("va_sold_gunThrone", nTrooper);
						object oRoyalHeavyTrooper = GetObjectByTag("ro_sold_hvyThrone", nTrooper);
						DelayCommand(2.0, ApplyEffectToObject(0, EffectVisualEffect(nVisualEffect, 0), oVakluHeavyTrooper, 0.0));
						DelayCommand(2.0, ApplyEffectToObject(0, EffectVisualEffect(nVisualEffect, 0), oVakluRifleTrooper, 0.0));
						DelayCommand(3.0, AssignCommand(oVakluHeavyTrooper, ClearAllActions()));
						DelayCommand(3.2, AssignCommand(oVakluHeavyTrooper, QueueExecution(oVakluHeavyTrooper, oRoyalHeavyTrooper, TalentFeat(28), nLethalAttacks)));
						DelayCommand(8.1, AssignCommand(oVakluHeavyTrooper, ActionPlayAnimation(108, 1.0, 0.0)));
						(nLethalAttacks--);
					}
					(nTrooper++);
				}
				}
				else {
					StageRifleTrooperCombat(6, bSideWithVaklu);
					QueueCombatExchange(GetObjectByTag("talia", 0), GetObjectByTag("vaklu", 0), 3, 1);
				int nTrooper = 0;
				nTrooper = 0;
				while ((nTrooper < 4)) {
					{
						object oRoyalHeavyTrooper = GetObjectByTag("ro_sold_hvyThrone", nTrooper);
						object oRoyalRifleTrooper = GetObjectByTag("ro_sold_gunThrone", nTrooper);
						object oVakluHeavyTrooper = GetObjectByTag("va_sold_hvyThrone", nTrooper);
						DelayCommand(2.0, ApplyEffectToObject(0, EffectVisualEffect(nVisualEffect, 0), oRoyalHeavyTrooper, 0.0));
						DelayCommand(2.0, ApplyEffectToObject(0, EffectVisualEffect(nVisualEffect, 0), oRoyalRifleTrooper, 0.0));
						DelayCommand(3.0, AssignCommand(oRoyalHeavyTrooper, ClearAllActions()));
						DelayCommand(3.0, AssignCommand(oRoyalHeavyTrooper, ActionPlayAnimation(108, 1.0, 0.0)));
						DelayCommand(5.2, AssignCommand(oRoyalHeavyTrooper, QueueExecution(oRoyalHeavyTrooper, oVakluHeavyTrooper, TalentFeat(11), nLethalAttacks)));
						(nLethalAttacks--);
					}
					(nTrooper++);
				}
				}
			}
			break;
		case 7:
			if (bSideWithVaklu) {
				int nTrooper = 0;
				object oVakluHeavyTrooper;
				object oVakluRifleTrooper;
				object oRoyalHeavyTrooper;
				object oRoyalRifleTrooper;
				nTrooper = 0;
				while ((nTrooper < 4)) {
					oVakluHeavyTrooper = GetObjectByTag("va_sold_hvyThrone", nTrooper);
					ChangeToStandardFaction(oVakluHeavyTrooper, 2);
					SetLocalBoolean(oVakluHeavyTrooper, SW_FLAG_AI_OFF, 0);
					ResetCreatureAILevel(oVakluHeavyTrooper);
					SetCommandable(1, oVakluHeavyTrooper);
					oVakluRifleTrooper = GetObjectByTag("va_sold_gunThrone", nTrooper);
					ChangeToStandardFaction(oVakluRifleTrooper, 2);
					SetLocalBoolean(oVakluRifleTrooper, SW_FLAG_AI_OFF, 0);
					SetCommandable(1, oVakluRifleTrooper);
					oRoyalHeavyTrooper = GetObjectByTag("ro_sold_hvyThrone", nTrooper);
					ChangeToStandardFaction(oRoyalHeavyTrooper, 1);
					SetLocalBoolean(oRoyalHeavyTrooper, SW_FLAG_AI_OFF, 0);
					ResetCreatureAILevel(oRoyalHeavyTrooper);
					SetCommandable(0, oRoyalHeavyTrooper);
					oRoyalRifleTrooper = GetObjectByTag("ro_sold_gunThrone", nTrooper);
					ChangeToStandardFaction(oRoyalRifleTrooper, 1);
					SetLocalBoolean(oRoyalRifleTrooper, SW_FLAG_AI_OFF, 0);
					SetCommandable(0, oRoyalRifleTrooper);
					(nTrooper++);
				}
			}
			else {
				int nTrooper = 0;
				object oVakluHeavyTrooper;
				object oVakluRifleTrooper;
				object oRoyalHeavyTrooper;
				object oRoyalRifleTrooper;
				nTrooper = 0;
				while ((nTrooper < 4)) {
					oVakluHeavyTrooper = GetObjectByTag("va_sold_hvyThrone", nTrooper);
					ChangeToStandardFaction(oVakluHeavyTrooper, 1);
					SetLocalBoolean(oVakluHeavyTrooper, SW_FLAG_AI_OFF, 0);
					SetCommandable(0, oVakluHeavyTrooper);
					ResetCreatureAILevel(oVakluHeavyTrooper);
					oVakluRifleTrooper = GetObjectByTag("va_sold_gunThrone", nTrooper);
					ChangeToStandardFaction(oVakluRifleTrooper, 1);
					SetLocalBoolean(oVakluRifleTrooper, SW_FLAG_AI_OFF, 0);
					SetCommandable(0, oVakluRifleTrooper);
					oRoyalHeavyTrooper = GetObjectByTag("ro_sold_hvyThrone", nTrooper);
					ChangeToStandardFaction(oRoyalHeavyTrooper, 2);
					SetLocalBoolean(oRoyalHeavyTrooper, SW_FLAG_AI_OFF, 0);
					ResetCreatureAILevel(oRoyalHeavyTrooper);
					SetCommandable(1, oRoyalHeavyTrooper);
					oRoyalRifleTrooper = GetObjectByTag("ro_sold_gunThrone", nTrooper);
					ChangeToStandardFaction(oRoyalRifleTrooper, 2);
					SetLocalBoolean(oRoyalRifleTrooper, SW_FLAG_AI_OFF, 0);
					SetCommandable(1, oRoyalRifleTrooper);
					(nTrooper++);
				}
			}
			break;
	}
}

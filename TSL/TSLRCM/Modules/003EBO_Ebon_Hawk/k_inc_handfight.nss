#include "k_inc_glob_party"

#include "k_inc_generic"

// Prototypes
void sub4();
object sub2(int intParam1);
void sub1();

void sub4() {
	AurPostString("Circle_Lose: Handmaiden loses fight against PC", 15, 15, 5.0);
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	SetLocalBoolean(oHandmaiden, 28, 0);
	SetLocalBoolean(oHandmaiden, 26, 1);
	oHandmaiden = sub2(0);
}

object sub2(int intParam1) {
	object oHandmaiden;
	object oPC = GetFirstPC();
	oHandmaiden = GetObjectByTag("Handmaiden", 0);
	SetMinOneHP(oPC, 0);
	SetMinOneHP(oHandmaiden, 0);
	effect efHeal = EffectHeal((GetMaxHitPoints(oPC) - GetCurrentHitPoints(oPC)));
	ApplyEffectToObject(0, efHeal, oPC, 0.0);
	effect effect3 = EffectHeal((GetMaxHitPoints(oHandmaiden) - GetCurrentHitPoints(oHandmaiden)));
	ApplyEffectToObject(0, effect3, oHandmaiden, 0.0);
	AssignCommand(oHandmaiden, ClearAllActions());
	AssignCommand(oHandmaiden, ClearAllEffects());
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(GetFirstPC(), ClearAllEffects());
	DelayCommand(1.1, AssignCommand(oHandmaiden, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	object oWp_gspawn_handmaiden = GetObjectByTag("wp_gspawn_handmaiden", 0);
	DelayCommand(1.5, AssignCommand(oHandmaiden, ActionMoveToLocation(GetLocation(oWp_gspawn_handmaiden), 0)));
	DelayCommand(1.5, AssignCommand(oHandmaiden, ActionDoCommand(SetFacing(GetFacing(oWp_gspawn_handmaiden)))));
	SetForfeitConditions(0);
	object oCargoDoor = GetObjectByTag("CargoDoor", 0);
	AssignCommand(oCargoDoor, ActionOpenDoor(oCargoDoor));
	int int5 = 0;
	int5 = 0;
	while (int5 < 12) {
		ChangeToStandardFaction(GetObjectByTag(GetNPCTag(int5), 0), 2);
		(int5++);
	}
	AurPostString(("Hand Fights = " + IntToString(GetGlobalNumber("003EBO_Hand_Fight"))), 10, 10, 6.0);
	return oHandmaiden;
}

void sub1() {
	AurPostString("Circle_Win: Handmaiden wins fight against PC", 15, 15, 5.0);
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	SetLocalBoolean(oHandmaiden, 28, 0);
	SetLocalBoolean(oHandmaiden, 29, 1);
	IncrementGlobalNumber("003EBO_Hand_Fight", 1);
	oHandmaiden = sub2(1);
}

void main() {
	int int1 = GetRunScriptVar();
	if (int1 == 0) {
		sub1();
	}
	else {
		sub4();
	}
}

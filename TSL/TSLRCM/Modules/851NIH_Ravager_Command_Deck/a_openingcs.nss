#include "k_inc_generic"
#include "k_inc_fakecombat"

// Prototypes
void sub10();
void sub9();
void sub8();
void sub5(object objectParam1);
void sub4(object objectParam1);
void sub2();
void sub1();

void sub10() {
	object oP_mand = SpawnAvailableNPC(2, GetLocation(GetObjectByTag("sp_mandalore_intro", 0)));
	if (!GetIsObjectValid(oP_mand)) {
		oP_mand = CreateObject(1, "p_mand", GetLocation(GetObjectByTag("sp_mandalore_intro", 0)), 0);
	}
	FAI_EnableFakeMode(oP_mand, 2);
}

void sub9() {
	int int1 = 0;
	while (int1 < 2) {
		{
			object oMandalorianEliteCS = GetObjectByTag("MandalorianEliteCS", int1);
			AssignCommand(oMandalorianEliteCS, ActionDoCommand(FAI_PerformFakeAttack(oMandalorianEliteCS, GetObjectByTag("SithCommandoCS", Random(5)), 1)));
		}
		(int1++);
	}
}

void sub8() {
	int int1 = 0;
	while (int1 < 3) {
		{
			object oMandalorianCS = GetObjectByTag("MandalorianCS", int1);
			AssignCommand(oMandalorianCS, ActionDoCommand(FAI_PerformFakeAttack(oMandalorianCS, GetObjectByTag("SithCommandoCS", 0), 1)));
		}
		(int1++);
	}
}

void sub5(object objectParam1) {
	effect efVisual = EffectVisualEffect(3019, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(objectParam1), 0.0);
}

void sub4(object objectParam1) {
	effect efVisual = EffectVisualEffect(3003, 0);
	ApplyEffectAtLocation(0, efVisual, GetLocation(objectParam1), 0.0);
}

void sub2() {
	int int1 = 0;
	int1 = 0;
	while (int1 < 9) {
		{
			object oSithCommandoCS = GetObjectByTag("SithCommandoCS", int1);
			float float1 = (IntToFloat(Random(100)) / 50.0);
			if (Random(2) == 0) {
				DelayCommand(float1, AssignCommand(oSithCommandoCS, ActionPlayAnimation(100, 1.0, 1.0)));
			}
			else {
				DelayCommand(float1, AssignCommand(oSithCommandoCS, ActionPlayAnimation(101, 1.0, 1.0)));
			}
		}
		(int1++);
	}
	int1 = 0;
	while (int1 < 3) {
		{
			object oSithExplosion = GetObjectByTag("SithExplosion", int1);
			float float3 = (IntToFloat(Random(100)) / 50.0);
			if (Random(2) == 0) {
				DelayCommand(float3, AssignCommand(oSithExplosion, ActionPlayAnimation(100, 1.0, 1.0)));
			}
			else {
				DelayCommand(float3, AssignCommand(oSithExplosion, ActionPlayAnimation(101, 1.0, 1.0)));
			}
		}
		(int1++);
	}
}

void sub1() {
	int int1 = 0;
	int1 = 0;
	while (int1 < 9) {
		{
			object oSithExplosion = GetObjectByTag("SithCommandoCS", int1);
			float float1 = (IntToFloat(Random(100)) / 100.0);
			DelayCommand(float1, CreatureFlourishWeapon(oSithExplosion));
			oSithExplosion = GetObjectByTag("SithExplosion", int1);
			DelayCommand(float1, CreatureFlourishWeapon(oSithExplosion));
		}
		(int1++);
	}
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			ActionPauseConversation();
			{
				int int3 = 0;
				float float1 = 0.0;
				int3 = 0;
				while (int3 < 5) {
				{
					object oN_sithcmndo001 = CreateObject(1, "n_sithcmndo001", GetLocation(GetObjectByTag(("sp_intro_sith" + IntToString((int3 + 1))), 0)), 0);
					object oTarget = GetObjectByTag(("wp_sith" + IntToString((int3 + 1))), 0);
					DelayCommand(float1, AssignCommand(oN_sithcmndo001, ActionForceMoveToObject(oTarget, 1, 1.0, 30.0)));
					DelayCommand((float1 + 0.1), AssignCommand(oN_sithcmndo001, ActionDoCommand(SetFacing(GetFacing(oTarget)))));
					float1 = (float1 + 0.5);
				}
					(int3++);
				}
				DelayCommand(6.0, SetDialogPlaceableCamera(3));
				DelayCommand(7.5, sub1());
				DelayCommand(8.3, SoundObjectPlay(GetObjectByTag("ShipHit1", 0)));
				DelayCommand(8.5, ApplyEffectToObject(1, EffectVisualEffect(6002, 0), GetFirstPC(), 2.0));
				DelayCommand(9.1, sub2());
				DelayCommand(10.5, SetDialogPlaceableCamera(1));
				DelayCommand(13.0, ActionResumeConversation());
			}
			break;
		case 1:
			{
				int int4;
				ClearAllActions();
				ActionPauseConversation();
				int4 = 0;
				while (int4 < 9) {
				{
					object oSithCommandoCS = GetObjectByTag("SithCommandoCS", int4);
					FAI_EnableFakeMode(oSithCommandoCS, 4);
				}
					(int4++);
				}
				int4 = 0;
				while (int4 < 3) {
				{
					object oMandalorianCS = GetObjectByTag("MandalorianCS", int4);
					FAI_EnableFakeMode(oMandalorianCS, 2);
				}
					(int4++);
				}
				ApplyEffectToObject(1, EffectVisualEffect(6002, 0), GetFirstPC(), 2.0);
				sub4(GetObjectByTag("wp_boom", 0));
				int4 = 1;
				while (int4 < 8) {
				{
					object oWp_boom = GetObjectByTag("wp_boom", int4);
					sub5(oWp_boom);
				}
					(int4++);
				}
				AurPostString("START FIRE!! BURN BRUN BURN!", 5, 20, 10.0);
				PlayRoomAnimation("851nih02", 8);
				SoundObjectPlay(GetObjectByTag("Fire_Crackle", 0));
				SoundObjectPlay(GetObjectByTag("Fire_Crackle", 1));
				SoundObjectPlay(GetObjectByTag("Fire_Steam_01", 0));
				SoundObjectPlay(GetObjectByTag("Fire_Steam_02", 0));
				object oWp_explosion = GetWaypointByTag("wp_explosion");
				int4 = 0;
				while (int4 < 3) {
				{
					object oSithExplosion = GetObjectByTag("SithExplosion", int4);
					effect efPush = EffectForcePushTargeted(GetLocation(oWp_explosion), 0);
					DelayCommand(0.2, ApplyEffectToObject(0, efPush, oSithExplosion, 0.0));
					DelayCommand(1.1, ApplyEffectToObject(2, EffectDeath(0, 1, 0), oSithExplosion, 0.0));
				}
					(int4++);
				}
				int4 = 0;
				while (int4 < 9) {
				{
					object oTarget2 = GetObjectByTag("SithCommandoCS", int4);
					float float3 = (IntToFloat(Random(100)) / 100.0);
					DelayCommand((1.0 + float3), AssignCommand(oTarget2, ActionDoCommand(SetFacing(180.0))));
					DelayCommand((1.0 + float3), AssignCommand(oTarget2, ActionDoCommand(FAI_PerformFakeAttack(oTarget2, GetObjectByTag("MandalorianCS", Random(3)), 0))));
				}
					(int4++);
				}
				int4 = 0;
				while (int4 < 3) {
				{
					object oTarget3 = GetObjectByTag("MandalorianCS", int4);
					DelayCommand(1.5, AssignCommand(oTarget3, ActionDoCommand(FAI_PerformFakeAttack(oTarget3, GetObjectByTag("SithCommandoCS", 5), 1))));
				}
					(int4++);
				}
				DelayCommand(3.0, ClearAllActions());
				DelayCommand(3.0, ActionResumeConversation());
			}
			break;
		case 2:
			ActionPauseConversation();
			{
				int int7 = 0;
				while (int7 < 9) {
				{
					object oTarget4 = GetObjectByTag("SithCommandoCS", int7);
					AssignCommand(oTarget4, ActionDoCommand(FAI_PerformFakeAttack(oTarget4, GetObjectByTag("MandalorianCS", Random(3)), 0)));
					AssignCommand(oTarget4, ActionDoCommand(FAI_PerformFakeAttack(oTarget4, GetObjectByTag("MandalorianCS", Random(3)), 0)));
					AssignCommand(oTarget4, ActionDoCommand(FAI_PerformFakeAttack(oTarget4, GetObjectByTag("MandalorianCS", Random(3)), 0)));
				}
					(int7++);
				}
				int7 = 0;
				while (int7 < 3) {
				{
					object oTarget5 = GetObjectByTag("MandalorianCS", int7);
					AssignCommand(oTarget5, ActionDoCommand(FAI_PerformFakeAttack(oTarget5, GetObjectByTag("SithCommandoCS", Random(8)), 0)));
				}
					(int7++);
				}
				object object38 = GetObjectByTag("MandalorianCS", 0);
				SetMinOneHP(object38, 0);
				AssignCommand(object38, ClearAllActions());
				DelayCommand(1.0, AssignCommand(object38, ActionForceMoveToObject(GetObjectByTag("wp_mandalorian_death", 0), 1, 1.0, 30.0)));
				DelayCommand(1.0, AssignCommand(object38, ActionDoCommand(ApplyEffectToObject(2, EffectDeath(0, 1, 0), object38, 0.0))));
				object object41 = GetObjectByTag("MandalorianCS", 1);
				object object43 = GetObjectByTag("MandalorianCS", 2);
				DelayCommand(2.0, AssignCommand(object41, ActionForceMoveToObject(GetObjectByTag("wp_mandalorian_move1", 0), 1, 1.0, 30.0)));
				DelayCommand(2.0, AssignCommand(object43, ActionForceMoveToObject(GetObjectByTag("wp_mandalorian_move2", 0), 1, 1.0, 30.0)));
				DelayCommand(3.0, sub8());
				DelayCommand(6.0, ActionResumeConversation());
			}
			break;
		case 3:
			ClearAllActions();
			ActionPauseConversation();
			{
				object oTarget6 = GetObjectByTag("MandalorianCS", 0);
				object oTarget7 = GetObjectByTag("MandalorianCS", 1);
				DelayCommand(1.0, AssignCommand(oTarget6, ClearAllActions()));
				DelayCommand(0.5, AssignCommand(oTarget7, ClearAllActions()));
				DelayCommand(1.0, AssignCommand(oTarget6, ActionForceMoveToObject(GetObjectByTag("wp_mandalorian_move1a", 0), 1, 1.0, 30.0)));
				DelayCommand(0.5, AssignCommand(oTarget7, ActionForceMoveToObject(GetObjectByTag("wp_mandalorian_move2a", 0), 1, 1.0, 30.0)));
				object oN_mandalorian002 = CreateObject(1, "n_mandalorian002", GetLocation(GetObjectByTag("sp_mandalorian1", 0)), 0);
				object object56 = CreateObject(1, "n_mandalorian002", GetLocation(GetObjectByTag("sp_mandalorian2", 0)), 0);
				FAI_EnableFakeMode(oN_mandalorian002, 2);
				FAI_EnableFakeMode(object56, 2);
				DelayCommand(2.5, AssignCommand(oN_mandalorian002, ActionForceMoveToObject(GetWaypointByTag("wp_mandalorian_move3"), 1, 1.0, 30.0)));
				DelayCommand(2.5, AssignCommand(object56, ActionForceMoveToObject(GetWaypointByTag("wp_mandalorian_move4"), 1, 1.0, 30.0)));
				int int12 = 0;
				int12 = 0;
				while (int12 < 5) {
				{
					object oTarget8 = GetObjectByTag("SithCommandoCS", int12);
					DelayCommand(2.5, AssignCommand(oTarget8, ActionDoCommand(FAI_PerformFakeAttack(oTarget8, GetObjectByTag("MandalorianEliteCS", Random(2)), 0))));
				}
					(int12++);
				}
				DelayCommand(4.0, sub9());
				DelayCommand(5.0, sub10());
				int12 = 0;
				while (int12 < 9) {
				{
					object oTarget9 = GetObjectByTag("SithCommandoCS", int12);
					SetMinOneHP(oTarget9, 0);
					DelayCommand(7.8, ApplyEffectToObject(2, EffectDeath(0, 1, 0), oTarget9, 0.0));
				}
					(int12++);
				}
				DelayCommand(8.0, ActionResumeConversation());
			}
			break;
		case 4:
			ClearAllActions();
			ActionPauseConversation();
			{
				int int14 = 0;
				int14 = 0;
				while (int14 < 3) {
					DestroyObject(GetObjectByTag("MandalorianCS", int14), 0.0, 0, 0.0, 0);
					DestroyObject(GetObjectByTag("MandalorianEliteCS", int14), 0.0, 0, 0.0, 0);
					(int14++);
				}
				effect effect8 = EffectMovementSpeedDecrease(30);
				object oMand = GetObjectByTag("Mand", 0);
				ApplyEffectToObject(2, effect8, oMand, 0.0);
				DelayCommand(1.0, AssignCommand(oMand, ActionForceMoveToObject(GetObjectByTag("wp_mandalore_intro", 0), 0, 1.0, 30.0)));
				DelayCommand(10.0, AssignCommand(oMand, ActionPlayAnimation(100, 1.0, 0.0)));
				DelayCommand(12.0, AssignCommand(oMand, ActionPlayAnimation(101, 1.0, 0.0)));
				DelayCommand(15.0, SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0));
				DelayCommand(16.0, ActionResumeConversation());
			}
			break;
	}
}

#include "k_inc_generic"

// Prototypes
void sub6();
void sub5();
void sub3();
void sub2(object objectParam1, object objectParam2);
object sub1(int intParam1);

void sub6() {
	object object1 = sub1(1);
	object oPC = GetFirstPC();
	int nGlobal = GetGlobalNumber("262TEL_Echani_Fights");
	SetLocalBoolean(object1, 31, 1);
	SetGlobalNumber("262TEL_Echani_Fights", (nGlobal + 1));
	AurPostString(("Victory! " + IntToString((nGlobal + 1))), 5, 5, 5.0);
}

void sub5() {
	AurPostString("k_inc_262: Circle_Lose", 5, 5, 3.0);
	object object1 = sub1(0);
	object oPC = GetFirstPC();
	SetLocalBoolean(object1, 40, 1);
	SetLocalBoolean(object1, 50, 0);
	SetLocalBoolean(object1, 51, 1);
	SetLocalBoolean(object1, 52, 0);
	if (GetGlobalNumber("262TEL_Echani_Fights") == 5) {
		SetLocalBoolean(object1, 35, 1);
	}
}

void sub3() {
	int int1;
	string string1;
	int nGlobal;
	object object1;
	int1 = 0;
	while (int1 < GetGlobalNumber("403DXN_Battle_CNPCs")) {
		nGlobal = GetGlobalNumber(("403DXN_Battle_CNPC" + IntToString(int1)));
		switch (nGlobal) {
			case 4:
				string1 = "handmaiden";
				break;
			case 3:
				string1 = "g0t0";
				break;
			case 2:
				string1 = "mand";
				break;
			case 1:
				string1 = "BaoDur";
				break;
			case 5:
				string1 = "hk47";
				break;
			case 0:
				string1 = "atton";
				break;
			case 6:
				string1 = "kreia";
				break;
			case 8:
				string1 = "t3m4";
				break;
			case 9:
				string1 = "visas";
				break;
			case 7:
				string1 = "mira";
				break;
			case 10:
				string1 = "hanharr";
				break;
			case 11:
				string1 = "disciple";
				break;
		}
		object1 = GetObjectByTag(string1, 0);
		AddPartyMember(nGlobal, object1);
		SetCommandable(1, object1);
		ChangeToStandardFaction(object1, 2);
		AssignCommand(object1, ClearAllActions());
		AssignCommand(object1, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
		AurPostString(("Restoring Party Member " + GetTag(object1)), 5, (3 + int1), 5.0);
		(int1++);
	}
}

void sub2(object objectParam1, object objectParam2) {
	DelayCommand(2.0, ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(objectParam1) - GetCurrentHitPoints(objectParam1))), objectParam1, 0.0));
	ChangeToStandardFaction(objectParam1, 5);
	AssignCommand(objectParam1, ClearAllActions());
	DelayCommand(1.0, AssignCommand(objectParam1, ClearAllActions()));
	DelayCommand(1.2, AssignCommand(objectParam1, ActionForceMoveToObject(objectParam2, 0, 1.0, 30.0)));
	DelayCommand(1.2, AssignCommand(objectParam1, ActionDoCommand(SetFacing(GetFacing(objectParam2)))));
}

object sub1(int intParam1) {
	object oSisterDojo;
	object oWp_dojo_sister1 = GetObjectByTag("wp_dojo_sister1", 0);
	object oPC = GetFirstPC();
	int int1;
	SetMinOneHP(oPC, 0);
	oSisterDojo = GetObjectByTag("SisterDojo", 0);
	sub2(oSisterDojo, oWp_dojo_sister1);
	DelayCommand(1.1, AssignCommand(oSisterDojo, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	if (GetGlobalNumber("262TEL_Echani_Fights") == 4) {
		int int3 = 0;
		int3 = 0;
		while (int3 < 1) {
			{
				object oDojo = GetObjectByTag("Dojo", int3);
				oWp_dojo_sister1 = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(OBJECT_SELF, 15))), 0);
				sub2(oDojo, oWp_dojo_sister1);
			}
			(int3++);
		}
	}
	else {
		if (GetGlobalNumber("262TEL_Echani_Fights") == 5) {
			int int6 = 0;
			int6 = 0;
			while (int6 < 4) {
				{
					object oTarget = GetObjectByTag("Dojo", int6);
					oWp_dojo_sister1 = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(OBJECT_SELF, 15))), 0);
					sub2(oTarget, oWp_dojo_sister1);
				}
				(int6++);
			}
		}
	}
	SetForfeitConditions(0);
	sub3();
	return oSisterDojo;
}

void main() {
	object oExiting = GetExitingObject();
	object object3;
	object oSisterDojo = GetObjectByTag("SisterDojo", 0);
	if (GetLocalBoolean(oSisterDojo, 30)) {
		AurPostString("Yo...", 5, 7, 5.0);
		if (GetIsPC(oExiting)) {
			SetLocalBoolean(oSisterDojo, 31, 0);
			sub1(0);
			SetLocalBoolean(oSisterDojo, 45, 0);
			AssignCommand(oSisterDojo, SurrenderToEnemies());
			CancelCombat(GetFirstPC());
			ChangeToStandardFaction(oSisterDojo, 5);
			AssignCommand(oSisterDojo, NoClicksFor(1.2));
			object oWp_dojo_handmaiden1 = GetObjectByTag("wp_dojo_handmaiden1", 0);
			DelayCommand(1.0, AssignCommand(oSisterDojo, ActionStartConversation(oExiting, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			DelayCommand(1.2, AssignCommand(oSisterDojo, ActionMoveToObject(oWp_dojo_handmaiden1, 0, 1.0)));
			DelayCommand(1.2, AssignCommand(oSisterDojo, ActionDoCommand(SetFacing(GetFacing(oWp_dojo_handmaiden1)))));
			sub5();
		}
		else {
			if ((GetTag(oExiting) != "SisterDojo") && (GetTag(oExiting) != "Dojo")) {
				return;
			}
			object3 = oExiting;
			if (!GetLocalBoolean(object3, 46)) {
				return;
			}
			SetLocalBoolean(object3, 46, 0);
			GiveXPToCreature(GetFirstPC(), ((GetLevelByPosition(1, object3) - 1) * 50));
			AssignCommand(object3, SurrenderToEnemies());
			AssignCommand(object3, NoClicksFor(1.2));
			ChangeToStandardFaction(object3, 5);
			if (GetGlobalNumber("262TEL_Echani_Fights") >= 4) {
				object oWp_dojo_sister1_defeat;
				if (GetTag(object3) == "SisterDojo") {
					oWp_dojo_sister1_defeat = GetObjectByTag("wp_dojo_sister1_defeat", 0);
				}
				else {
					oWp_dojo_sister1_defeat = GetObjectByTag(("wp_dojo_sister" + IntToString(GetLocalNumber(object3, 15))), 0);
				}
				IncrementGlobalNumber("262TEL_Echani_Killed", 1);
				DelayCommand(5.0, AssignCommand(object3, ClearAllActions()));
				DelayCommand(5.0, AssignCommand(object3, ActionForceMoveToObject(oWp_dojo_sister1_defeat, 0, 1.0, 30.0)));
				DelayCommand(5.0, AssignCommand(object3, ActionDoCommand(SetFacing(GetFacing(oWp_dojo_sister1_defeat)))));
				int nGlobal = GetGlobalNumber("262TEL_Echani_Killed");
				if ((GetGlobalNumber("262TEL_Echani_Fights") == 4) && (nGlobal == 2)) {
					sub6();
				}
				else {
					if ((GetGlobalNumber("262TEL_Echani_Fights") == 5) && (nGlobal == 5)) {
						sub6();
					}
				}
			}
			else {
				sub6();
			}
		}
	}
}

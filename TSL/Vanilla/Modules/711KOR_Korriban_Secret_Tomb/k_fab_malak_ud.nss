#include "k_inc_hawk"

// Prototypes
void sub3(string stringParam1);
void sub2();
void sub1();

void sub3(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void sub2() {
	AurPostString("k_inc_korriban: QuestSuccess() entered", 10, 14, 10.0);
	object oAreaObject;
	object oPC = GetFirstPC();
	int nLen;
	string string1;
	effect effect1 = EffectHealForcePoints(400);
	ApplyEffectToObject(2, effect1, oPC, 0.0);
	switch (GetGlobalNumber("711KOR_Vision_Track")) {
		case 1:
			AddJournalQuestEntry("hidden_power", 40, 0);
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			AurPostString(("Vision Track - " + IntToString(GetGlobalNumber("711KOR_Vision_Track"))), 5, 5, 2.0);
			nLen = 1;
			while ((nLen <= 5)) {
				DestroyObject(GetObjectByTag(("g_jedi" + IntToString(nLen)), 0), 0.0, 0, 0.0, 0);
				(nLen++);
			}
			SetMinOneHP(GetFirstPC(), 0);
			AssignCommand(GetFirstPC(), ClearAllEffects());
			{
				int int4 = 0;
				object o711_norm_door = GetObjectByTag("711_norm_door", int4);
				while (GetIsObjectValid(o711_norm_door)) {
					SetLocked(o711_norm_door, 0);
					SetPlotFlag(o711_norm_door, 0);
					(int4++);
				o711_norm_door = GetObjectByTag("711_norm_door", int4);
				}
			}
			break;
		case 3:
			AddJournalQuestEntry("hidden_power", 50, 0);
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			AurPostString(("Vision Track - " + IntToString(GetGlobalNumber("711KOR_Vision_Track"))), 5, 5, 2.0);
			oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
			nLen = GetStringLength("g_reps");
			while (GetIsObjectValid(oAreaObject)) {
				string1 = GetStringLeft(GetTag(oAreaObject), nLen);
				if (((string1 == "g_reps") || (string1 == "g_mand"))) {
					AssignCommand(oAreaObject, SurrenderToEnemies());
					AssignCommand(oAreaObject, CancelCombat(GetFirstPC()));
					DestroyObject(oAreaObject, 0.0, 0, 0.0, 0);
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			SetMinOneHP(GetFirstPC(), 0);
			{
				int int9 = 0;
				object o711_2nd_door = GetObjectByTag("711_2nd_door", int9);
				while (GetIsObjectValid(o711_2nd_door)) {
					SetLocked(o711_2nd_door, 0);
					SetPlotFlag(o711_2nd_door, 0);
					(int9++);
				o711_2nd_door = GetObjectByTag("711_2nd_door", int9);
				}
			}
			break;
		case 5:
			AurPostString("k_inc_korriban case 5: Fight with Kreia is done - destroy everyone!", 5, 9, 15.0);
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			{
				object oVisasMarr = GetObjectByTag("KreiaEvil", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("Atton", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("Disciple", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("Hanharr", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("HK47", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("T3M4", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("G0T0", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("Mira", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("Handmaiden", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("Mand", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("BaoDur", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				oVisasMarr = GetObjectByTag("VisasMarr", 0);
				AssignCommand(oVisasMarr, ClearAllActions());
				AssignCommand(oVisasMarr, DestroyObject(oVisasMarr, 0.0, 0, 0.0, 0));
				SetMinOneHP(GetFirstPC(), 0);
				int int11 = 0;
				object o711_last_door = GetObjectByTag("711_last_door", int11);
				while (GetIsObjectValid(o711_last_door)) {
					SetLocked(o711_last_door, 0);
					SetPlotFlag(o711_last_door, 0);
					(int11++);
				o711_last_door = GetObjectByTag("711_last_door", int11);
				}
			}
			break;
		case 9:
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			SetMinOneHP(GetFirstPC(), 0);
			{
				int int13 = 0;
				object oCrypt_door = GetObjectByTag("crypt_door", 0);
				while (GetIsObjectValid(oCrypt_door)) {
					SetLocked(oCrypt_door, 0);
					SetPlotFlag(oCrypt_door, 0);
					(int13++);
				oCrypt_door = GetObjectByTag("crypt_door", int13);
				}
				object oRev_end = GetObjectByTag("rev_end", 0);
				if ((!GetIsObjectValid(oRev_end))) {
					AurPostString("k_inc_korriban: rev_end DOES NOT EXIST", 8, 8, 8.0);
				return;
				}
				AurPostString("k_inc_korriban: Play Kreia's congratulations", 8, 9, 8.0);
				AssignCommand(oRev_end, ClearAllActions());
				AssignCommand(oRev_end, ActionWait(2.0));
				AssignCommand(oRev_end, ActionStartConversation(GetFirstPC(), "kreia_tm", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			break;
	}
}

void sub1() {
	AurPostString("k_inc_korriban: QuestFail() entered", 10, 13, 10.0);
	object object1;
	int int1;
	object oDeath_invis = GetObjectByTag("death_invis", 0);
	if (GetIsObjectValid(oDeath_invis)) {
		AssignCommand(oDeath_invis, DelayCommand(0.5, ClearAllActions()));
		AssignCommand(oDeath_invis, DelayCommand(0.5, ActionStartConversation(GetFirstPC(), "pc_death", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
	switch (GetGlobalNumber("711KOR_Vision_Track")) {
		case 1:
			sub2();
			break;
		case 3:
			sub2();
			break;
		case 5:
			sub2();
			break;
		case 7:
			sub2();
			break;
		case 9:
			sub2();
			break;
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
				int nCurHP = GetCurrentHitPoints(GetFirstPC());
				if (((GetCurrentHitPoints(GetFirstPC()) < 5) && (!GetLocalBoolean(OBJECT_SELF, 42)))) {
					SetLocalBoolean(OBJECT_SELF, 42, 1);
					SurrenderToEnemies();
					CancelCombat(GetFirstPC());
					NoClicksFor(1.2);
					DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
					AddJournalQuestEntry("hidden_power", 40, 0);
					sub1();
				}
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
							if (((GetCurrentHitPoints(OBJECT_SELF) < 5) && (!GetLocalBoolean(OBJECT_SELF, 40)))) {
								AddJournalQuestEntry("hidden_power", 40, 0);
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								SetXP(GetFirstPC(), (((GetLevelByPosition(1, OBJECT_SELF) - 1) * 50) + GetXP(GetFirstPC())));
								SurrenderToEnemies();
								CancelCombat(GetFirstPC());
								NoClicksFor(1.2);
								ChangeToStandardFaction(OBJECT_SELF, 5);
								DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
								if ((GetGlobalNumber("711KOR_Vision_Track") == 3)) {
									int nGlobal = GetGlobalNumber("711KOR_Mand_Dead");
									AurPostString(("Mandies Killed: " + IntToString(nGlobal)), 5, 5, 2.0);
									if ((nGlobal == 5)) {
										sub2();
									}
									IncrementGlobalNumber("711KOR_Mand_Dead", 1);
								}
								if (((GetGlobalNumber("711KOR_Vision_Track") == 1) && (GetTag(OBJECT_SELF) == "npc_v_malak"))) {
									sub2();
								}
								if ((GetGlobalNumber("711KOR_Vision_Track") >= 5)) {
									sub2();
								}
							}
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == 1011)) {
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
													sub3("wp_homebase");
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}

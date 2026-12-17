#include "k_inc_kor_fail"

void QuestSuccess() {
	AurPostString("k_inc_korriban: QuestSuccess() entered", 10, 14, 10.0);
	object oAreaObject;
	object oPC = GetFirstPC();
	int nLen;
	string sTag;
	effect eHealFP = EffectHealForcePoints(400);
	ApplyEffectToObject(2, eHealFP, oPC, 0.0);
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
				int nDoor = 0;
				object o711_norm_door = GetObjectByTag("711_norm_door", nDoor);
				while (GetIsObjectValid(o711_norm_door)) {
					SetLocked(o711_norm_door, 0);
					SetPlotFlag(o711_norm_door, 0);
					(nDoor++);
					o711_norm_door = GetObjectByTag("711_norm_door", nDoor);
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
				sTag = GetStringLeft(GetTag(oAreaObject), nLen);
				if (((sTag == "g_reps") || (sTag == "g_mand"))) {
					AssignCommand(oAreaObject, SurrenderToEnemies());
					AssignCommand(oAreaObject, CancelCombat(GetFirstPC()));
					DestroyObject(oAreaObject, 0.0, 0, 0.0, 0);
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			SetMinOneHP(GetFirstPC(), 0);
			{
				int nDoor = 0;
				object o711_2nd_door = GetObjectByTag("711_2nd_door", nDoor);
				while (GetIsObjectValid(o711_2nd_door)) {
					SetLocked(o711_2nd_door, 0);
					SetPlotFlag(o711_2nd_door, 0);
					(nDoor++);
					o711_2nd_door = GetObjectByTag("711_2nd_door", nDoor);
				}
			}
			break;
		case 5:
			AurPostString("k_inc_korriban case 5: Fight with Kreia is done - destroy everyone!", 5, 9, 15.0);
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			{
				object oCompanion = GetObjectByTag("KreiaEvil", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("Atton", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("Disciple", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("Hanharr", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("HK47", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("T3M4", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("G0T0", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("Mira", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("Handmaiden", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("Mand", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("BaoDur", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				oCompanion = GetObjectByTag("VisasMarr", 0);
				AssignCommand(oCompanion, ClearAllActions());
				AssignCommand(oCompanion, DestroyObject(oCompanion, 0.0, 0, 0.0, 0));
				SetMinOneHP(GetFirstPC(), 0);
				int nDoor = 0;
				object o711_last_door = GetObjectByTag("711_last_door", nDoor);
				while (GetIsObjectValid(o711_last_door)) {
					SetLocked(o711_last_door, 0);
					SetPlotFlag(o711_last_door, 0);
					(nDoor++);
					o711_last_door = GetObjectByTag("711_last_door", nDoor);
				}
			}
			break;
		case 9:
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			SetMinOneHP(GetFirstPC(), 0);
			{
				int nDoor = 0;
				object oCrypt_door = GetObjectByTag("crypt_door", 0);
				while (GetIsObjectValid(oCrypt_door)) {
					SetLocked(oCrypt_door, 0);
					SetPlotFlag(oCrypt_door, 0);
					(nDoor++);
					oCrypt_door = GetObjectByTag("crypt_door", nDoor);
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

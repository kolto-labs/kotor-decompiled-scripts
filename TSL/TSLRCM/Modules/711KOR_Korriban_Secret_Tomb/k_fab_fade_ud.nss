#include "k_inc_generic"
#include "k_inc_utility"
// Prototypes
void sub2();
void sub1();

void sub2() {
	object oAreaObject;
	int nLen;
	int int2;
	string string1;
	object oPC = GetFirstPC();
	effect effect1 = EffectHealForcePoints(400);
	ApplyEffectToObject(0, effect1, oPC, 0.0);
	switch (GetGlobalNumber("711KOR_Vision_Track")) {
		case 1:
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			AurPostString(("Vision Track - " + IntToString(GetGlobalNumber("711KOR_Vision_Track"))), 5, 5, 2.0);
			nLen = 1;
			while ((nLen <= 5)) {
				DestroyObject(GetObjectByTag(("g_jedi" + IntToString(nLen)), 0), 0.0, 0, 0.0, 0);
				(nLen++);
			}
			SetMinOneHP(GetFirstPC(), 0);
			AssignCommand(GetFirstPC(), ClearAllEffects());
			int2 = 0;
			{
				object o711_norm_door = GetObjectByTag("711_norm_door", int2);
				while (GetIsObjectValid(o711_norm_door)) {
					SetLocked(o711_norm_door, 0);
					SetPlotFlag(o711_norm_door, 0);
					(int2++);
				o711_norm_door = GetObjectByTag("711_norm_door", int2);
				}
			}
			break;
		case 3:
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
			int2 = 0;
			{
				object o711_2nd_door = GetObjectByTag("711_2nd_door", int2);
				while (GetIsObjectValid(o711_2nd_door)) {
					SetLocked(o711_2nd_door, 0);
					SetPlotFlag(o711_2nd_door, 0);
					(int2++);
				o711_2nd_door = GetObjectByTag("711_2nd_door", int2);
				}
			}
			break;
		case 5:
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
				int2 = 0;
				object o711_last_door = GetObjectByTag("711_last_door", int2);
				while (GetIsObjectValid(o711_last_door)) {
					SetLocked(o711_last_door, 0);
					SetPlotFlag(o711_last_door, 0);
					(int2++);
				o711_last_door = GetObjectByTag("711_last_door", int2);
				}
			}
			break;
		case 9:
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			{
				object oRevan_fake = GetObjectByTag("revan_fake", 0);
				if ((!GetIsObjectValid(oRevan_fake))) {
				return;
				}
				AssignCommand(oRevan_fake, ClearAllActions());
				AssignCommand(oRevan_fake, ActionWait(1.0));
				AssignCommand(oRevan_fake, ActionStartConversation(GetFirstPC(), "revan", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			break;
		case 10:
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			int2 = 0;
			{
				object oCrypt_door = GetObjectByTag("crypt_door", 0);
				while (GetIsObjectValid(oCrypt_door)) {
					SetLocked(oCrypt_door, 0);
					SetPlotFlag(oCrypt_door, 0);
					(int2++);
				oCrypt_door = GetObjectByTag("crypt_door", int2);
				}
				object oRev_end = GetObjectByTag("rev_end", 0);
				if ((!GetIsObjectValid(oRev_end))) {
				return;
				}
				AssignCommand(oRev_end, ClearAllActions());
				AssignCommand(oRev_end, ActionWait(2.0));
				AssignCommand(oRev_end, ActionStartConversation(GetFirstPC(), "rev_end", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			break;
		case 11:
			IncrementGlobalNumber("711KOR_Vision_Track", 1);
			SetMinOneHP(GetFirstPC(), 0);
			int2 = 0;
			{
				object object44 = GetObjectByTag("crypt_door", 0);
				while (GetIsObjectValid(object44)) {
					SetLocked(object44, 0);
					SetPlotFlag(object44, 0);
					(int2++);
				object44 = GetObjectByTag("crypt_door", int2);
				}
				object object47 = GetObjectByTag("rev_end", 0);
				if ((!GetIsObjectValid(object47))) {
				return;
				}
				AssignCommand(object47, ClearAllActions());
				AssignCommand(object47, ActionWait(2.0));
				AssignCommand(object47, ActionStartConversation(GetFirstPC(), "kreia_tm", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
			break;
	}
}

void sub1() {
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
		case 10:
			sub2();
			break;
		case 11:
			sub2();
			break;
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1003)) {
		if (((GetCurrentHitPoints(GetFirstPC()) < 5) && (!GetLocalBoolean(OBJECT_SELF, 42)))) {
			SetLocalBoolean(OBJECT_SELF, 42, 1);
			SurrenderToEnemies();
			CancelCombat(GetFirstPC());
			NoClicksFor(4.0);
			if ((GetGlobalNumber("711KOR_VISION_TRACK") == 9)) {
				AssignCommand(GetFirstPC(), ClearAllActions());
				DelayCommand(0.5, AssignCommand(GetFirstPC(), ActionPlayAnimation(26, 1.0, (-1.0))));
				DelayCommand(2.0, AssignCommand(OBJECT_SELF, ActionPlayAnimation(105, 1.0, 0.0)));
				DelayCommand(3.0, sub1());
			}
			else {
				DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0);
				sub1();
			}
		}
	}
	else {
		if ((int1 == 1006)) {
			if (((GetCurrentHitPoints(OBJECT_SELF) < 5) && (!GetLocalBoolean(OBJECT_SELF, 40)))) {
				SetLocalBoolean(OBJECT_SELF, 40, 1);
				SetXP(GetFirstPC(), (((GetLevelByPosition(1, OBJECT_SELF) - 1) * 50) + GetXP(GetFirstPC())));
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
				if (GetGlobalNumber("711KOR_Vision_track")) {
					DelayCommand(2.0, sub2());
				}
				if ((GetGlobalNumber("711KOR_Vision_Track") >= 5)) {
					sub2();
				}
			}
		}
		else {
			if ((int1 == HOSTILE_RETREAT)) {
				UT_ReturnToBase("wp_homebase");
			}
		}
	}
}
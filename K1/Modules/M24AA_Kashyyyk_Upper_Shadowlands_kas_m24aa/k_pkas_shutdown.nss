#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub8(int intParam1, object objectParam2);
void sub5(int intParam1);
void sub3(int intParam1);
int sub1(object objectParam1);

void sub8(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(objectParam2, SW_PLOT_BOOLEAN_03, intParam1);
	}
	return;
}

void sub5(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

void sub3(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

int sub1(object objectParam1) {
	return UT_GetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oPC = GetFirstPC();
	object oAreaObject = GetNearestObjectByTag("kas24_pgener_01", OBJECT_SELF, 1);
	object oKas24_beastspeak = GetObjectByTag("kas24_beastspeak", 0);
	if (((GetIsObjectValid(oAreaObject) == TRUE) && (GetDistanceToObject(oAreaObject) < 10.0)) && (sub1(oAreaObject) == 0)) {
		oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 1);
		while (GetIsObjectValid(oAreaObject)) {
			if ((GetTag(oAreaObject) == "kas24_pgener_01") || (GetTag(oAreaObject) == "kas24_poffice_01")) {
				AssignCommand(oAreaObject, ChangeToStandardFaction(OBJECT_SELF, 1));
			}
			else {
				if (GetTag(oAreaObject) == "kas24_emitter") {
					AssignCommand(GetNearestObjectByTag("sonicemitter", oAreaObject, 1), sub3(1));
				}
			}
			oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 1);
		}
	}
	sub5(1);
	SoundObjectStop(GetNearestObjectByTag("sonicemitter", OBJECT_SELF, 1));
	ActionPlayAnimation(201, 1.0, 0.0);
	SetEmittersOffGlobal((GetEmittersOffGlobal() + 1));
	if (GetEmittersOffGlobal() == 2) {
		object object13 = GetFirstObjectInArea(GetArea(OBJECT_SELF), 64);
		while (GetIsObjectValid(object13)) {
			if (GetTag(object13) == "kas24_emitter") {
				AssignCommand(object13, sub3(1));
				AssignCommand(object13, ActionPlayAnimation(201, 1.0, 0.0));
				SoundObjectStop(GetNearestObjectByTag("sonicemitter", object13, 1));
			}
			object13 = GetNextObjectInArea(GetArea(OBJECT_SELF), 1);
		}
		if (GetJournalEntry("kas24_tachpoaching") > 0) {
			AddJournalQuestEntry("kas24_tachpoaching", 50, 0);
		}
		AddJournalQuestEntry("kas24_removepoachers", 40, 0);
		sub8(1, GetArea(OBJECT_SELF));
		SetPoacherJobLocal(0);
		NoClicksFor(1.2);
		DelayCommand(1.0, AssignCommand(oKas24_beastspeak, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "")));
	}
}

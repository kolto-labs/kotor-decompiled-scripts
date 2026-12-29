#include "k_inc_hawk"

// Prototypes
void sub2();
void sub1();

void sub2() {
	int int1;
	object oRECapt;
	int1 = 0;
	while ((int1 < 20)) {
		oRECapt = GetObjectByTag("REThug4", int1);
		if (GetIsObjectValid(oRECapt)) {
			DestroyObject(oRECapt, 0.0, 0, 0.0, 0);
		}
		oRECapt = GetObjectByTag("REThug5", int1);
		if (GetIsObjectValid(oRECapt)) {
			DestroyObject(oRECapt, 0.0, 0, 0.0, 0);
		}
		(int1++);
	}
	oRECapt = GetObjectByTag("RECapt", 0);
	if (GetIsObjectValid(oRECapt)) {
		DestroyObject(oRECapt, 0.0, 0, 0.0, 0);
	}
}

void sub1() {
	object oPC = GetFirstPC();
	CancelCombat(oPC);
	int int1;
	object oRECapt;
	int1 = 0;
	while ((int1 < 20)) {
		oRECapt = GetObjectByTag("REThug4", int1);
		if (GetIsObjectValid(oRECapt)) {
			ChangeToStandardFaction(oRECapt, 5);
			CancelCombat(oRECapt);
		}
		oRECapt = GetObjectByTag("REThug5", int1);
		if (GetIsObjectValid(oRECapt)) {
			ChangeToStandardFaction(oRECapt, 5);
			CancelCombat(oRECapt);
		}
		(int1++);
	}
	oRECapt = GetObjectByTag("RECapt", 0);
	if (GetIsObjectValid(oRECapt)) {
		ChangeToStandardFaction(oRECapt, 5);
		CancelCombat(oRECapt);
	}
}

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			sub1();
			sub2();
			SignalEvent(GetArea(GetFirstPC()), EventUserDefined(1));
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			break;
		default:
			AurPostString("ERROR on 004EBO slaver attack level!", 5, 15, 10.0);
			break;
	}
}

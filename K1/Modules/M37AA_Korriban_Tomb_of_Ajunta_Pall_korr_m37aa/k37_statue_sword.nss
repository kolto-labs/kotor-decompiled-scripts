#include "k_inc_utility"

// Globals
	int intGLOB_28 = 24;

// Prototypes
void sub7(int intParam1);
void sub5(int intParam1);
int sub3();
int sub1();

void sub7(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
}

void sub5(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub3() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02);
}

int sub1() {
	return UT_GetTalkedToBooleanFlag(OBJECT_SELF);
}

void main() {
	if ((sub1() && (sub3() == 0))) {
		object object1 = GetItemPossessedBy(OBJECT_SELF, "k37_itm_freednf1");
		object object3 = GetItemPossessedBy(OBJECT_SELF, "k37_itm_freednf2");
		object object5 = GetItemPossessedBy(OBJECT_SELF, "k37_itm_freedont");
		if (((GetIsObjectValid(object1) == 1) || (GetIsObjectValid(object3) == 1))) {
			sub5(0);
		}
		else {
			if ((GetIsObjectValid(object5) == 1)) {
				sub5(1);
			}
		}
		object oKor37_freedon = GetObjectByTag("kor37_freedon", 0);
		object oPC = GetFirstPC();
		DelayCommand(1.0, AssignCommand(oKor37_freedon, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
		sub7(1);
		SetLocked(OBJECT_SELF, 1);
	}
}

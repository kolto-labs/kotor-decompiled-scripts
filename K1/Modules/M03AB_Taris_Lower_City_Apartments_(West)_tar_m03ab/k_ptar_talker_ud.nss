#include "k_inc_utility"
#include "k_inc_generic"

void sub5(object objectParam1);

void sub5(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oCalo032 = GetObjectByTag("calo032", 0);
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 2000:
			if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			}
			else {
				CancelCombat(oCalo032);
				UT_SetTalkedToBooleanFlag(oCalo032, 1);
				AssignCommand(oCalo032, ClearAllActions());
				AssignCommand(oCalo032, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
				AssignCommand(oCalo032, ActionMoveToObject(GetObjectByTag("tar03_npcext", 0), 0, 1.0));
				ActionWait(2.0);
				ActionResumeConversation();
				sub5(oCalo032);
			}
			break;
	}
}

#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_generic"

void sub2(object objectParam1);

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oCalo031 = GetObjectByTag("calo031", 0);
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 2000:
			Db_PostString("CALO LEAVE", 5, 5, 5.0);
			ActionResumeConversation();
			CancelCombat(oCalo031);
			sub2(oCalo031);
			AssignCommand(oCalo031, ClearAllActions());
			DelayCommand(3.0, AssignCommand(oCalo031, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0)));
			DelayCommand(3.5, AssignCommand(oCalo031, ActionMoveToObject(GetObjectByTag("p_exit", 0), 0, 1.0)));
			break;
	}
}

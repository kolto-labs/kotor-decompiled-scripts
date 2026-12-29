#include "k_inc_utility"
#include "k_inc_debug"

void sub3(object objectParam1, object objectParam2);

void sub3(object objectParam1, object objectParam2) {
	SetCommandable(1, objectParam1);
	AssignCommand(objectParam1, ClearAllActions());
	AssignCommand(objectParam1, ActionMoveToObject(objectParam2, 1, 1.0));
}

void main() {
	object oTar04_maingate = GetObjectByTag("tar04_maingate", 0);
	object oHendarsfate = GetObjectByTag("hendarsfate", 0);
	object oOutcastMan046 = GetObjectByTag("OutcastMan046", 0);
	object object7;
	int int1;
	Db_PostString("UNLOCKING GATE", 5, 5, 5.0);
	SetPlotFlag(oHendarsfate, 0);
	AssignCommand(oTar04_maingate, ActionOpenDoor(oTar04_maingate));
	UT_SetPlotBooleanFlag(oTar04_maingate, SW_PLOT_BOOLEAN_01, 1);
	AssignCommand(GetPartyMemberByIndex(0), ActionMoveToObject(GetObjectByTag("tar04_wpparty", 0), 1, 1.0));
	DelayCommand(1.0, sub3(GetPartyMemberByIndex(1), GetObjectByTag("tar04_wpparty1", 0)));
	ActionPauseConversation();
	UT_SetPlotBooleanFlag(GetObjectByTag("tar04_tpparty", 0), SW_PLOT_BOOLEAN_01, 1);
	ExecuteScript("k_act_cmusic_on", OBJECT_SELF, 0xFFFFFFFF);
}

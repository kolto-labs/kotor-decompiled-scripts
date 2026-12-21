#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_tar_move"

void main() {
	object oMainGate = GetObjectByTag("tar04_maingate", 0);
	object oHendar = GetObjectByTag("hendarsfate", 0);
	object oOutcast = GetObjectByTag("OutcastMan046", 0);
	object oUnused;
	int nUnused;
	Db_PostString("UNLOCKING GATE", 5, 5, 5.0);
	SetPlotFlag(oHendar, 0);
	AssignCommand(oMainGate, ActionOpenDoor(oMainGate));
	UT_SetPlotBooleanFlag(oMainGate, SW_PLOT_BOOLEAN_01, 1);
	AssignCommand(GetPartyMemberByIndex(0), ActionMoveToObject(GetObjectByTag("tar04_wpparty", 0), 1, 1.0));
	DelayCommand(1.0, TAR_MovePartyMember(GetPartyMemberByIndex(1), GetObjectByTag("tar04_wpparty1", 0)));
	ActionPauseConversation();
	UT_SetPlotBooleanFlag(GetObjectByTag("tar04_tpparty", 0), SW_PLOT_BOOLEAN_01, 1);
	ExecuteScript("k_act_cmusic_on", OBJECT_SELF, 0xFFFFFFFF);
}

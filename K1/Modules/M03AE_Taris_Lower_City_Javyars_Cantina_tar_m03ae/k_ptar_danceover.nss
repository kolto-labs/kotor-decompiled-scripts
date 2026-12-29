#include "k_inc_utility"
#include "k_inc_generic"

void sub2(object objectParam1);

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oLynsekla = GetObjectByTag("lynsekla", 0);
	object oBibsurool = GetObjectByTag("bibsurool", 0);
	object oP_exit = GetObjectByTag("p_exit", 0);
	object oNPC = GetPartyMemberByIndex(1);
	AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
	oNPC = GetPartyMemberByIndex(2);
	AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
	sub2(oLynsekla);
	sub2(oBibsurool);
	AssignCommand(oLynsekla, UT_PlotMoveObject(oP_exit, 0));
	AssignCommand(oBibsurool, UT_PlotMoveObject(oP_exit, 0));
}

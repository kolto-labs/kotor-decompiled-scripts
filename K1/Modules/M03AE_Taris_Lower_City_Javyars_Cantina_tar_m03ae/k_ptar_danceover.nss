#include "k_inc_tar"
#include "k_inc_generic"

void main() {
	object oLynsekla = GetObjectByTag("lynsekla", 0);
	object oBibsurool = GetObjectByTag("bibsurool", 0);
	object oP_exit = GetObjectByTag("p_exit", 0);
	object oNPC = GetPartyMemberByIndex(1);
	AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
	oNPC = GetPartyMemberByIndex(2);
	AssignCommand(oNPC, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
	TAR_MarkForCleanup(oLynsekla);
	TAR_MarkForCleanup(oBibsurool);
	AssignCommand(oLynsekla, TAR_PlotMoveObject(oP_exit, 0));
	AssignCommand(oBibsurool, TAR_PlotMoveObject(oP_exit, 0));
}

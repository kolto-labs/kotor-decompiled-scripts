#include "k_inc_kor37"

void main() {
	object oKor37_freedon = GetObjectByTag("kor37_freedon", 0);
	object oUser = GetLastUsedBy();
	object oK37_inv_statue = GetObjectByTag("k37_inv_statue", 0);
	if (((GetIsObjectValid(oKor37_freedon) && (!UT_GetPlotBooleanFlag(oK37_inv_statue, SW_PLOT_BOOLEAN_02))) && (UT_GetTalkedToBooleanFlag(oKor37_freedon) == 1))) {
		AssignCommand(oK37_inv_statue, ActionStartConversation(oUser, "", 0, 0, 0, "", "", "", "", "", "", 0));
	}
	else {
		object oNPC = GetPartyMemberByIndex(0);
		object oFreedon = GetObjectByTag("kor37_freedon", 0);
		if ((((!UT_GetPlotBooleanFlag(GetObjectByTag("k37_trg_ajunta", 0), SW_PLOT_BOOLEAN_01)) && GetIsObjectValid(oFreedon)) && (UT_GetTalkedToBooleanFlag(oFreedon) == 0))) {
			UT_SetPlotBooleanFlag(GetObjectByTag("k37_trg_ajunta", 0), SW_PLOT_BOOLEAN_01, 1);
			SetCommandable(1, oFreedon);
			UT_NPC_InitConversation("kor37_freedon", "", OBJECT_INVALID);
		}
	}
}

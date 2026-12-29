#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if ((GetEnteringObject() == oNPC) && (GetGlobalBoolean("K_KOR_PORT_FEE") == FALSE)) {
		object oKor33_portauthor = GetObjectByTag("kor33_portauthor", 0);
		AssignCommand(oKor33_portauthor, ClearAllActions());
		UT_NPC_InitConversation("kor33_portauthor", "", OBJECT_INVALID);
	}
}

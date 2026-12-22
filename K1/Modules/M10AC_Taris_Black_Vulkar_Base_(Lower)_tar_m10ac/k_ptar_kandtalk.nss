#include "k_inc_tar"

void main() {

	object oInvis = GetObjectByTag("tar10_kandtalker", 0);

	if (UT_GetTalkedToBooleanFlag(oInvis) == FALSE)
		{
			SetPartyLeader(-1);

			NoClicksFor(1.2);

			DelayCommand(1.0, AssignCommand(oInvis, ActionStartConversation(oInvis, "", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE)));
		}
}

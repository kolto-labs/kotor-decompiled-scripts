#include "k_inc_unk_elder"

void main() {

	object oEntering = GetEnteringObject();


	if ((((GetIsPC(oEntering) == TRUE) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == FALSE)) && (GetGlobalBoolean("Unk_One_Dead") == TRUE)))
		{
			Db_PostString("setting leader 1");
			Db_PrintInteger(SetPartyLeader(-1));
			UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);

			if ((!GetGlobalBoolean("Unk_RedHostile")))
				{
					AssignCommand(GetObjectByTag("unk42_redelder", 0), ActionStartConversation(GetFirstPC(), "", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE));
				}
		}
}

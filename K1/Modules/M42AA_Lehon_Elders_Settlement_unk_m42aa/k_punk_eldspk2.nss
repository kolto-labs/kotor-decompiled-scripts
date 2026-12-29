#include "k_inc_unk"

// Compiled bytecode invokes a stripped 1-int helper on SetPartyLeader(-1); name inferred.
void DebugLeader(int nResult) {
}

void main() {

	object oEntering = GetEnteringObject();

	if (((GetIsPC(oEntering) == TRUE) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == FALSE) && (GetGlobalBoolean("Unk_One_Dead") == TRUE)))
		{
			Db_PostString("setting leader 1", 5, 5, 1.0);
			DebugLeader(SetPartyLeader(-1));
			UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);

			if ((!GetGlobalBoolean("Unk_RedHostile")))
				{
					AssignCommand(GetObjectByTag("unk42_redelder", 0), ActionStartConversation(GetFirstPC(), "", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE));
				}
		}
}

#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	if (((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0) && (GetGlobalNumber("G_FinalChoice") > 0))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetAreaUnescapable(1);
		SetPartyLeader((-1));
		Db_PostString("firing end trigger", 5, 5, 1.0);
		if ((GetGlobalBoolean("Unk_BlackHostile") == 1)) {
			Db_PostString("red ending", 5, 5, 1.0);
			AssignCommand(GetObjectByTag("invis", 0), ActionStartConversation(GetPCSpeaker(), "unk41_endr", 0, 0, 0, "", "", "", "", "", ""));
		}
		else {
			if ((GetGlobalBoolean("Unk_RedHostile") == 1)) {
				Db_PostString("black ending", 5, 5, 1.0);
				AssignCommand(GetObjectByTag("invis", 0), ActionStartConversation(GetPCSpeaker(), "unk41_endb", 0, 0, 0, "", "", "", "", "", ""));
			}
		}
	}
}

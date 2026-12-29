#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		Db_PostString("ONE LINER", 5, 5, 5.0);
		SetGlobalBoolean("TAR_GORTONONELINER", 1);
		AssignCommand(GetObjectByTag("GortonColu021", 0), ClearAllActions());
		UT_NPC_InitConversation("GortonColu021", "tar02_gorton21", OBJECT_INVALID);
	}
}

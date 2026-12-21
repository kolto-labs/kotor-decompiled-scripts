#include "k_inc_tar"
#include "k_inc_generic"

void main() {
	object oCalo031 = GetObjectByTag("calo031", 0);
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 2000:
			Db_PostString("CALO LEAVE", 5, 5, 5.0);
			ActionResumeConversation();
			CancelCombat(oCalo031);
			TAR_MarkForCleanup(oCalo031);
			AssignCommand(oCalo031, ClearAllActions());
			DelayCommand(3.0, AssignCommand(oCalo031, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0)));
			DelayCommand(3.5, AssignCommand(oCalo031, ActionMoveToObject(GetObjectByTag("p_exit", 0), 0, 1.0)));
			break;
	}
}

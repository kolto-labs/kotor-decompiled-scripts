#include "k_inc_exec"

void main() {
	int nScene = GetScriptParameter(1);
	switch (nScene) {
		case 0:
			{
				object oKadron = GetObjectByTag("kadron", 0);
				ActionPauseConversation();
				AssignCommand(oKadron, ActionMoveToObject(GetObjectByTag("wp_kadron_end_walk", 0), 0, 1.0));
				AssignCommand(oKadron, ActionDoCommand(SetFacing(90.0)));
				AssignCommand(oKadron, ActionDoCommand(SetLockOrientationInDialog(oKadron, 1)));
				DelayCommand(3.0, ActionResumeConversation());
				AssignCommand(GetFirstPC(), ActionDoCommand(SetFacing(180.0)));
				AssignCommand(GetFirstPC(), ActionDoCommand(SetLockOrientationInDialog(GetFirstPC(), 1)));
			}
			break;
		case 1:
			ActionPauseConversation();
			{
				object oVaklu = GetObjectByTag("vaklu", 0);
				ChangeToStandardFaction(oVaklu, 4);
				int nSoldier = 0;
				nSoldier = 0;
				while ((nSoldier < 3)) {
				{
					object oSoldier = GetObjectByTag("ro_sold_gunThrone", nSoldier);
					ChangeToStandardFaction(oSoldier, 2);
					DelayCommand(2.0, QueueExecution(oSoldier, oVaklu, TalentFeat(18), 1));
				}
					(nSoldier++);
				}
				DelayCommand(6.0, ActionResumeConversation());
			}
			break;
		case 2:
			{
				object oTalia = GetObjectByTag("Talia", 0);
				object oVaklu = GetObjectByTag("Vaklu", 0);
				object oKadron = GetObjectByTag("Kadron", 0);
				int nSoldier = 0;
				nSoldier = 0;
				while ((nSoldier < 3)) {
				{
					object oSoldier = GetObjectByTag("ro_sold_gunThrone", nSoldier);
					DelayCommand(1.0, AssignCommand(oSoldier, ActionMoveToObject(GetObjectByTag((("wp_firingsquad" + IntToString((nSoldier + 1))) + "_end"), 0), 0, 1.0)));
					DelayCommand(12.0, DestroyObject(oSoldier, 0.0, 1, 0.0, 0));
				}
					(nSoldier++);
				}
				SetCreatureAILevel(oKadron, 3);
				DelayCommand(3.0, AssignCommand(oVaklu, ActionMoveToObject(GetObjectByTag("wp_vaklu_end", 0), 0, 1.0)));
				DelayCommand(6.0, AssignCommand(oTalia, ActionMoveToObject(GetObjectByTag("wp_talia_end", 0), 0, 1.0)));
				DelayCommand(8.0, AssignCommand(oKadron, ActionMoveToObject(GetObjectByTag("wp_kadron_end", 0), 0, 1.0)));
				DelayCommand(14.0, DestroyObject(oVaklu, 0.0, 1, 0.0, 0));
				DelayCommand(14.0, DestroyObject(oKadron, 0.0, 1, 0.0, 0));
				DelayCommand(14.0, DestroyObject(oTalia, 0.0, 1, 0.0, 0));
				SetLockOrientationInDialog(GetFirstPC(), 0);
				AssignCommand(GetFirstPC(), DelayCommand(8.0, SetGlobalFadeOut(0.1, 2.0, 0.0, 0.0, 0.0)));
				AssignCommand(GetFirstPC(), DelayCommand(8.0, SetFadeUntilScript()));
			}
			break;
		case 3:
			break;
	}
}

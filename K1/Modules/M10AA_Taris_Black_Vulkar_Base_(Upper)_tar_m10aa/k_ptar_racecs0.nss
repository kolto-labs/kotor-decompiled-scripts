#include "k_inc_tar"

void main() {
	object oTar11_csvulkar = GetObjectByTag("tar11_csvulkar", 0);
	object oTar11_wpcsvulkar = GetObjectByTag("tar11_wpcsvulkar", 0);
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
	TAR_MarkForCleanup(oTar11_csvulkar);
	AssignCommand(oTar11_csvulkar, ActionMoveToObject(GetFirstPC(), 0, 1.0));
	DelayCommand(9.0, AssignCommand(oTar11_csvulkar, ActionMoveToObject(oTar11_wpcsvulkar, 0, 1.0)));
	DelayCommand(10.0, AssignCommand(GetFirstPC(), ActionMoveToObject(oTar11_wpcsvulkar, 0, 1.0)));
	DelayCommand(11.0, SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0));
	ActionPauseConversation();
	ActionWait(12.0);
	ActionResumeConversation();
}

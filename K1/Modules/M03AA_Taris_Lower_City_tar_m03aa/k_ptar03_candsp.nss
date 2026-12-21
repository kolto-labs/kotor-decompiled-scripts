#include "k_inc_utility"
#include "k_inc_tar_scene"

void StageCanderous() {
	object oCanderous = GetObjectByTag("Canderous033", 0);
	TAR_SetActorForCleanup(oCanderous);
	AssignCommand(oCanderous, ActionMoveToObject(GetObjectByTag("BlackVulka035", 0), 0, 2.0));
}

void main() {
	ActionPauseConversation();
	ActionWait(5.0);
	ActionDoCommand(StageCanderous());
	ActionWait(5.0);
	ActionResumeConversation();
}

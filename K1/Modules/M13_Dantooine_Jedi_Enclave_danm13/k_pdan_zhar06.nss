#include "k_inc_dan"

void main() {
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
	AssignCommand(GetFirstPC(), ClearAllActions());
	AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("wp_dan_cut3", 0), 1, 1.0));
	DelayCommand(1.5, AssignCommand(GetCarth(), JumpToObject(GetObjectByTag("dan13_wp_carth_halk", 0), 1)));
}

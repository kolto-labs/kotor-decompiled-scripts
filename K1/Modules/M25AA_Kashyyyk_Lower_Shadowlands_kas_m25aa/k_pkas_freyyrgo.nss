#include "k_inc_kas"

void main() {
	object oKas25_freyyrexit = GetWaypointByTag("kas25_freyyrexit");
	ActionPauseConversation();
	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
	DelayCommand(3.0, ActionResumeConversation());
	SetGlobalBoolean("K_KAS_SWOOP_POINT_02", 0);
	SetHelpedFreyyrGlobal(1);
	ActionMoveToObject(oKas25_freyyrexit, 1, 1.0);
}

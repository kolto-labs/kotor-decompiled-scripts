#include "k_inc_utility"

void main() {
	object oPtar_trapdoor = GetObjectByTag("ptar_trapdoor", 0);
	object oTar09_shielddrd = GetObjectByTag("tar09_shielddrd", 0);
	ChangeToStandardFaction(oTar09_shielddrd, 1);
	DelayCommand(1.0, AssignCommand(oPtar_trapdoor, ActionCloseDoor(oPtar_trapdoor)));
	DelayCommand(1.5, SignalEvent(oPtar_trapdoor, EventUserDefined(2000)));
	SetLocked(oPtar_trapdoor, 1);
	ActionPauseConversation();
	ActionWait(4.0);
	ActionResumeConversation();
}

#include "k_inc_end"

void main() {
	ActionDoCommand(PlayExplosion("end_wp_cut10", 1, 1));
	ActionWait(0.5);
	ActionDoCommand(PlayExplosion("end_wp_cut11", 1, 1));
	ActionWait(0.5);
	ActionCloseDoor(OBJECT_SELF);
	SetLocked(OBJECT_SELF, 1);
	ActionWait(2.0);
	ActionDoCommand(SignalEvent(GetCutsceneObject(3), EventUserDefined(0)));
}

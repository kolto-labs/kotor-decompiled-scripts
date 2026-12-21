#include "k_inc_end"

void main() {
	if ((GetTraskState() == TRASK_BRIDGE_DONE)) {
		if ((GetDistanceBetween(GetTrask(), GetFirstPC()) > 10.0)) {
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			DelayCommand(0.5, SetGlobalFadeIn(0.0, 0.5, 0.0, 0.0, 0.0));
			UT_TeleportWholeParty(GetObjectByTag("wp_end_room3_1", 0), GetObjectByTag("wp_end_room3_2", 0), OBJECT_INVALID);
		}
		TalkTrask();
	}
}

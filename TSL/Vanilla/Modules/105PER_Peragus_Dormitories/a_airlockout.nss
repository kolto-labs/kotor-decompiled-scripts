#include "k_inc_disguise"

void main() {
	if ((GetGlobalBoolean("G_PER_In_Space_Suit") == 1)) {
		ActionOpenDoor(OBJECT_SELF);
		return;
	}
	object oItem = GetItemPossessedBy(GetFirstPC(), "spacesuit");
	if ((!GetIsObjectValid(oItem))) {
		BarkString(OBJECT_SELF, 48577);
		return;
	}
	object oNearestAirlockInnerDoor_105PER = GetNearestObjectByTag("AirlockInnerDoor_105PER", OBJECT_SELF, 1);
	SetPlayerRestrictMode(1);
	SetGlobalBoolean("G_PER_In_Space_Suit", 1);
	NoClicksFor(1.5);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, DonSpaceSuit());
	DelayCommand(1.5, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
	DelayCommand(1.0, AssignCommand(oNearestAirlockInnerDoor_105PER, ActionCloseDoor(oNearestAirlockInnerDoor_105PER)));
}

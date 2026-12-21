#include "k_inc_utility"
#include "k_inc_debug"

void DeactivateHudrowCage() {
	ActionPlayAnimation(202, 1.0, 0.0);
}

void main() {
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	object oCagePlaceable = GetObjectByTag("tar08_tortcage", 0);
	object oHudrow = GetObjectByTag("hudrow081", 0);
	object oCageSound = GetObjectByTag("TotureCage", 0);
	if ((((GetDistanceBetween(oNearest, OBJECT_SELF) > 15.0) && (GetGlobalBoolean("Tar_HudrowFree") == 0)) || (!GetIsObjectValid(oNearest)))) {
		SetGlobalBoolean("Tar_HudrowFree", 1);
		if (GetIsObjectValid(oCageSound)) {
			Db_PostString("CAGE SND OFF", 5, 5, 5.0);
			SoundObjectStop(oCageSound);
		}
		else {
			Db_PostString("BAD CAGE SND", 5, 5, 5.0);
		}
		AssignCommand(oCagePlaceable, DeactivateHudrowCage());
		AssignCommand(oHudrow, ClearAllEffects());
		UT_NPC_InitConversation("Hudrow081", "tar08_hudrow081", OBJECT_INVALID);
	}
}

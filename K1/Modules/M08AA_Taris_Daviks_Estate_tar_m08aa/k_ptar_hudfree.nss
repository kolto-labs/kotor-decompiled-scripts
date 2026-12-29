#include "k_inc_utility"
#include "k_inc_debug"

void sub2();

void sub2() {
	ActionPlayAnimation(202, 1.0, 0.0);
}

void main() {
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	object oTar08_tortcage = GetObjectByTag("tar08_tortcage", 0);
	object oHudrow081 = GetObjectByTag("hudrow081", 0);
	object oTotureCage = GetObjectByTag("TotureCage", 0);
	if (((GetDistanceBetween(oNearest, OBJECT_SELF) > 15.0) && (GetGlobalBoolean("Tar_HudrowFree") == FALSE)) || (!GetIsObjectValid(oNearest))) {
		SetGlobalBoolean("Tar_HudrowFree", 1);
		if (GetIsObjectValid(oTotureCage)) {
			Db_PostString("CAGE SND OFF", 5, 5, 5.0);
			SoundObjectStop(oTotureCage);
		}
		else {
			Db_PostString("BAD CAGE SND", 5, 5, 5.0);
		}
		AssignCommand(oTar08_tortcage, sub2());
		AssignCommand(oHudrow081, ClearAllEffects());
		UT_NPC_InitConversation("Hudrow081", "tar08_hudrow081", OBJECT_INVALID);
	}
}

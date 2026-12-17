#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oTar05_corpsepile = GetObjectByTag("tar05_corpsepile", 0);
	object object3;
	object object4 = GetLastUsedBy();
	Db_PostString("EATING", 5, 5, 5.0);
	if ((GetIsObjectValid(object3 = GetItemPossessedBy(oTar05_corpsepile, "g_w_fraggren01")) && (GetTag(object4) == "tar05_stampy"))) {
		DestroyObject(object3, 0.0, 0, 0.0);
		DelayCommand(3.0, ApplyEffectToObject(0, EffectChoke(), object4, 0.0));
		DelayCommand(6.0, ApplyEffectToObject(0, EffectDeath(1, 1), object4, 0.0));
		AddJournalQuestEntry("tar_rancor", 99, 0);
		GivePlotXP("tar_misc", 20);
	}
	else {
		if ((GetIsObjectValid(object3 = GetItemPossessedBy(oTar05_corpsepile, "g_w_thermldet01")) && (GetTag(object4) == "tar05_stampy"))) {
			DestroyObject(object3, 0.0, 0, 0.0);
			DelayCommand(6.0, ApplyEffectToObject(0, EffectDeath(1, 1), object4, 0.0));
			AddJournalQuestEntry("tar_rancor", 99, 0);
			GivePlotXP("tar_misc", 20);
		}
	}
}

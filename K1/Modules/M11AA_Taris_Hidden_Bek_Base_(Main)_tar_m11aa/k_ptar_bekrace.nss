#include "k_inc_tar"

void main() {
	TAR_MarkForCleanup(GetObjectByTag("gadonthek112", 0));
	ApplyEffectToObject(0, EffectHeal((GetMaxHitPoints(GetFirstPC()) - GetCurrentHitPoints(GetFirstPC()))), GetFirstPC(), 0.0);
	DelayCommand(0.1, StartNewModule("tar_m03af", "", "", "", "", "", "", ""));
}

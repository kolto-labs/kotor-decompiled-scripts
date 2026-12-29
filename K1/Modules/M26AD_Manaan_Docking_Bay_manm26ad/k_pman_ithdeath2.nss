#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(4.0);
	ApplyEffectToObject(1, EffectBeam(2053, GetObjectByTag("Vekdroid", 0), 0, 0), GetObjectByTag("Ithorak", 0), 2.0);
	DelayCommand(0.3, ApplyEffectToObject(0, EffectVisualEffect(1039, 0), GetObjectByTag("Ithorak", 0), 0.0));
	DelayCommand(0.6, ApplyEffectToObject(0, EffectDeath(0, 1), GetObjectByTag("Ithorak", 0), 0.0));
	DelayCommand(1.0, SetDialogPlaceableCamera(15));
}

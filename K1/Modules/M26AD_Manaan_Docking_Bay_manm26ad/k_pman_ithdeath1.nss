#include "k_inc_utility"

void main() {
	object oIthorak = GetObjectByTag("Ithorak", 0);
	object oVekdroid = GetObjectByTag("Vekdroid", 0);
	UT_ActionPauseConversation(9.0);
	AssignCommand(oVekdroid, PlayAnimation(21, 1.0, 8.0));
	DelayCommand(1.0, AssignCommand(oIthorak, ActionMoveToObject(oVekdroid, 0, 0.5)));
	DelayCommand(3.0, AssignCommand(oIthorak, PlayAnimation(107, 1.0, 0.0)));
	DelayCommand(4.5, AssignCommand(oIthorak, PlayAnimation(113, 1.0, 0.0)));
	DelayCommand(5.5, PlaySound("cs_grenbeep"));
	DelayCommand(6.0, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oVekdroid), 0.0));
	DelayCommand(6.1, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), GetFirstPC(), 0.0));
	DelayCommand(6.2, ApplyEffectToObject(0, EffectVisualEffect(1007, 0), oVekdroid, 0.0));
	DelayCommand(6.3, ApplyEffectToObject(0, EffectDeath(0, 1), oIthorak, 0.0));
	DelayCommand(6.3, ApplyEffectToObject(1, EffectDamage(1000, 8, 0), oVekdroid, 0.0));
	DelayCommand(1.2, SetDialogPlaceableCamera(16));
	DelayCommand(5.8, SetDialogPlaceableCamera(17));
	DelayCommand(7.3, SetDialogPlaceableCamera(18));
}

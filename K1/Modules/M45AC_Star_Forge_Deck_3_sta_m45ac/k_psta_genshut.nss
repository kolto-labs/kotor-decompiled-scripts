#include "k_inc_utility"

void main() {
	object oNearestSta_invis_beam6 = GetNearestObjectByTag("sta_invis_beam6", OBJECT_SELF, 1);
	location lLocation = GetLocation(oNearestSta_invis_beam6);
	effect efVisual = EffectVisualEffect(3003, 0);
	effect eVisual = EffectVisualEffect(1007, 0);
	UT_ActionPauseConversation(5.5);
	DelayCommand(0.7, ApplyEffectAtLocation(0, efVisual, lLocation, 0.0));
	DelayCommand(0.8, UT_CreateObject(64, "sta_smoke", lLocation));
	PlayAnimation(200, 1.0, 0.0);
}

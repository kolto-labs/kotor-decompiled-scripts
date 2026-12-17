#include "k_inc_utility"

void main() {
	object oNearestSta_invis_beam6 = GetNearestObjectByTag("sta_invis_beam6", OBJECT_SELF, 1);
	location location1 = GetLocation(oNearestSta_invis_beam6);
	effect efVisual = EffectVisualEffect(3003, 0);
	effect effect3 = EffectVisualEffect(1007, 0);
	UT_ActionPauseConversation(5.5);
	DelayCommand(0.7, ApplyEffectAtLocation(0, efVisual, location1, 0.0));
	DelayCommand(0.8, UT_CreateObject(64, "sta_smoke", location1));
	PlayAnimation(200, 1.0, 0.0);
}

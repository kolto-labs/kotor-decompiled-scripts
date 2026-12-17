#include "k_inc_utility"

void main() {
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	object oSta_way_bastwait = GetObjectByTag("sta_way_bastwait", 0);
	UT_ActionPauseConversation(6.0);
	AssignCommand(oSta_bastila, SetFacing(GetFacing(oSta_way_bastwait)));
	DelayCommand(1.0, AssignCommand(oSta_bastila, PlayAnimation(4, 1.0, 25.0)));
	DelayCommand(1.3, SetDialogPlaceableCamera(32));
	DelayCommand(3.8, SetDialogPlaceableCamera(34));
	DelayCommand(3.8, ApplyEffectToObject(0, EffectVisualEffect(1015, 0), oSta_bastila, 0.0));
}

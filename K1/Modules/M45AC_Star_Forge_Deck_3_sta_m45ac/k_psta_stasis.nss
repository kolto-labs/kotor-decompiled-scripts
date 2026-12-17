#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	object oPC = GetFirstPC();
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	object oSta_way_party0 = GetObjectByTag("sta_way_party0", 0);
	location lLocation = GetLocation(oSta_way_party0);
	effect effect1 = EffectCutSceneParalyze();
	effect efVisual = EffectVisualEffect(2008, 0);
	UT_ActionPauseConversation(2.52);
	if (GetIsObjectValid(oNPC)) {
		PlaySound("v_imp_stun");
		DelayCommand(0.2, AssignCommand(oSta_bastila, ActionCastFakeSpellAtLocation(29, lLocation, 0)));
		DelayCommand(1.0, SetDialogPlaceableCamera(26));
		DelayCommand(1.3, ApplyEffectToObject(2, effect1, oNPC, 0.0));
		DelayCommand(1.3, ApplyEffectToObject(2, efVisual, oNPC, 0.0));
		DelayCommand(1.7, SetDialogPlaceableCamera(31));
	}
}

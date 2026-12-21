#include "k_inc_utility"

void main() {
	object oSta_door_freeze = GetObjectByTag("sta_door_freeze", 0);
	object oK_sta_sithfreeze = GetObjectByTag("k_sta_sithfreeze", 0);
	object oK_sta_sithfreeze2 = GetObjectByTag("k_sta_sithfreeze2", 0);
	object oK_sta_sithfreeze3 = GetObjectByTag("k_sta_sithfreeze3", 0);
	UT_ActionPauseConversation(3.0);
	AssignCommand(oK_sta_sithfreeze, ActionCastFakeSpellAtLocation(23, GetLocation(oSta_door_freeze), 0));
	DelayCommand(0.2, AssignCommand(oK_sta_sithfreeze2, ActionCastFakeSpellAtLocation(23, GetLocation(oSta_door_freeze), 0)));
	DelayCommand(0.4, AssignCommand(oK_sta_sithfreeze3, ActionCastFakeSpellAtLocation(23, GetLocation(oSta_door_freeze), 0)));
	DelayCommand(0.5, ApplyEffectToObject(2, EffectVisualEffect(2041, 0), oSta_door_freeze, 0.0));
}

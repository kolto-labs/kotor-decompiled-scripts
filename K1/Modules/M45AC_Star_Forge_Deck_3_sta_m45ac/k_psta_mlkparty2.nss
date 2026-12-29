#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oBastila = GetObjectByTag("Bastila", 0);
	object oCarth = GetObjectByTag("Carth", 0);
	object oDarthMalak400 = GetObjectByTag("DarthMalak400", 0);
	UT_ActionPauseConversation(4.0);
	RemovePartyMember(2);
	RemovePartyMember(0);
	ChangeToStandardFaction(oCarth, 5);
	ChangeToStandardFaction(oBastila, 5);
	PlaySound("v_imp_stun");
	AssignCommand(oDarthMalak400, ActionCastFakeSpellAtObject(46, oPC, 0));
	DelayCommand(0.5, ApplyEffectToObject(2, EffectParalyze(), oBastila, 0.0));
	DelayCommand(0.5, ApplyEffectToObject(2, EffectVisualEffect(2008, 0), oBastila, 0.0));
	DelayCommand(0.5, ApplyEffectToObject(2, EffectParalyze(), oCarth, 0.0));
	DelayCommand(0.5, ApplyEffectToObject(2, EffectVisualEffect(2008, 0), oCarth, 0.0));
}

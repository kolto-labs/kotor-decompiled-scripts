#include "k_inc_utility"
#include "k_inc_sta_party"
#include "k_inc_debug"

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	object oSta_45darthMalak = GetObjectByTag("sta_45darthMalak", 0);
	talent talSpell = TalentSpell(29);
	UT_ActionPauseConversation(3.0);
	if (GetIsImmune(oNPC, 6, OBJECT_INVALID)) {
		Db_PostString("Party Member IMMUNE to Paralysis", 10, 10, 5.0);
	}
	else {
		Db_PostString("Party Member not IMMUNE to Paralysis", 10, 10, 5.0);
	}
	STA_RemoveActiveParty();
	ChangeToStandardFaction(oNPC, 5);
	SetPlotFlag(oNPC, 1);
	CancelCombat(oSta_45darthMalak);
	AssignCommand(oNPC, ClearAllActions());
	DelayCommand(0.2, AssignCommand(oSta_45darthMalak, ActionUseTalentOnObject(talSpell, oNPC)));
	DelayCommand(0.8, ApplyEffectToObject(2, EffectParalyze(), oNPC, 0.0));
	DelayCommand(0.90000004, ApplyEffectToObject(2, EffectVisualEffect(2008, 0), oNPC, 0.0));
	DelayCommand(1.0, SetDialogPlaceableCamera(46));
}

#include "k_inc_end"

void main() {
	object oTrask = GetTrask();
	object oSith2 = GetObjectByTag("end_sith2", 0);
	object oSith3 = GetObjectByTag("end_sith3", 0);
	object oPartyLeader = GetPartyMemberByIndex(0);
	SetMinOneHP(oSith2, 0);
	SetMinOneHP(oSith3, 0);
	ExecuteScript("k_pend_aion", oSith2, 0xFFFFFFFF);
	ExecuteScript("k_pend_aion", oSith3, 0xFFFFFFFF);
	ChangeToStandardFaction(oSith2, 1);
	ChangeToStandardFaction(oSith3, 1);
	ExecuteScript("k_pman_npcstart", oTrask, 0xFFFFFFFF);
	AssignCommand(oTrask, ClearAllActions());
	DelayCommand(0.1, AssignCommand(oTrask, ActionMoveToObject(oSith2, 1, 1.0)));
	DelayCommand(3.0, AssignCommand(oTrask, ActionAttack(oSith2, 0)));
	AssignCommand(oSith3, ClearAllActions());
	DelayCommand(0.1, AssignCommand(oSith3, ActionMoveToObject(oPartyLeader, 1, 1.0)));
	DelayCommand(3.0, AssignCommand(oSith3, ActionAttack(oPartyLeader, 0)));
	object oArea = GetArea(OBJECT_SELF);
	MusicBattleStop(oArea);
	DelayCommand(0.1, MusicBackgroundPlay(oArea));
}

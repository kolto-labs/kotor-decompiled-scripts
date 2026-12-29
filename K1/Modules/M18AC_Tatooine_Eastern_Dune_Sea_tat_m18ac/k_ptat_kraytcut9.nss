#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_kraytdrag = GetObjectByTag("tat18_kraytdrag", 0);
 	object oArea = GetArea(OBJECT_SELF);
 	ActionPauseConversation();
 	DelayCommand(4.0, ActionResumeConversation());
 	PlaySound("c_kraytdrg_dead");
 	ApplyEffectToObject(0, EffectDamage(GetCurrentHitPoints(oTat18_kraytdrag), 8, 0), oTat18_kraytdrag, 0.0);
 	DelayCommand(3.0, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(4.0, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	SetKraytDeadGlobal(1);
 	AddJournalQuestEntry("tat18ac_dragonhunt", 70, 0);
 	AddJournalQuestEntry("tat17_starmap", 80, 0);
 	MusicBattleStop(oArea);
 }

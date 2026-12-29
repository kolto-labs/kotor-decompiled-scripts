#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_wp_explod3 = GetWaypointByTag("tat18_wp_explod3");
 	object oTat18_wp_explod4 = GetWaypointByTag("tat18_wp_explod4");
 	object oTat18_wp_explod5 = GetWaypointByTag("tat18_wp_explod5");
 	object oTat18_wp_explod6 = GetWaypointByTag("tat18_wp_explod6");
 	object oTat18_wp_explod7 = GetWaypointByTag("tat18_wp_explod7");
 	object oTat18_wp_explod8 = GetWaypointByTag("tat18_wp_explod8");
 	ActionPauseConversation();
 	DelayCommand(3.0, ActionResumeConversation());
 	DelayCommand(0.5, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(1.5, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(2.5, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(3.5, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(4.5, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(0.0, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod3), 0.0));
 	DelayCommand(0.8, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod4), 0.0));
 	DelayCommand(1.5, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod5), 0.0));
 	DelayCommand(1.8, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod6), 0.0));
 	DelayCommand(2.8, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod7), 0.0));
 	DelayCommand(3.5, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod8), 0.0));
 }

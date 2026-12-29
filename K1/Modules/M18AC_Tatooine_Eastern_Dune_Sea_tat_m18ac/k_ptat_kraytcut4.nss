#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_wp_explod1 = GetWaypointByTag("tat18_wp_explod1");
 	object oTat18_wp_explod2 = GetWaypointByTag("tat18_wp_explod2");
 	DelayCommand(1.0, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(2.0, ApplyEffectToObject(0, EffectVisualEffect(6002, 0), oPC, 0.0));
 	DelayCommand(0.8, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod1), 0.0));
 	DelayCommand(1.6, ApplyEffectAtLocation(0, EffectVisualEffect(3003, 0), GetLocation(oTat18_wp_explod2), 0.0));
 }

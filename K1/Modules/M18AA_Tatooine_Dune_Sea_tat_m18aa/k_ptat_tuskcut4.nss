#include "k_inc_tat"

 void main() {
 	object oTat18_wp_tuskmov = GetWaypointByTag("tat18_wp_tuskmov");
 	object oTat18_wp_tuskmo2 = GetWaypointByTag("tat18_wp_tuskmo2");
 	object oTat18_wp_tuskmo3 = GetWaypointByTag("tat18_wp_tuskmo3");
 	object oTat18_wp_tuskmo4 = GetWaypointByTag("tat18_wp_tuskmo4");
 	object oTat18_wp_tuskam6 = GetWaypointByTag("tat18_wp_tuskam6");
 	object oTat18_tusken04 = GetObjectByTag("tat18_tusken04", 0);
 	object oTarget = GetObjectByTag("tat18_tusken04", 1);
 	object oTarget2 = GetObjectByTag("tat18_tusken04", 2);
 	object oTarget3 = GetObjectByTag("tat18_tusken04", 3);
 	ChangeToStandardFaction(oTat18_tusken04, 1);
 	ChangeToStandardFaction(oTarget, 1);
 	ChangeToStandardFaction(oTarget2, 1);
 	ChangeToStandardFaction(oTarget3, 1);
 	AssignCommand(oTat18_tusken04, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmov, 1, 1.0)));
 	AssignCommand(oTarget, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo2, 1, 1.0)));
 	AssignCommand(oTarget2, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo3, 1, 1.0)));
 	AssignCommand(oTarget3, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo4, 1, 1.0)));
 }

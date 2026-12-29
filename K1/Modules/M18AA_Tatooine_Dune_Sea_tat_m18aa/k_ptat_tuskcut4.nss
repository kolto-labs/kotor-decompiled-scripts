#include "k_inc_tat"

 void main() {
 	object oTat18_wp_tuskmov = GetWaypointByTag("tat18_wp_tuskmov");
 	object oTat18_wp_tuskmo2 = GetWaypointByTag("tat18_wp_tuskmo2");
 	object oTat18_wp_tuskmo3 = GetWaypointByTag("tat18_wp_tuskmo3");
 	object oTat18_wp_tuskmo4 = GetWaypointByTag("tat18_wp_tuskmo4");
 	object oTat18_wp_tuskam6 = GetWaypointByTag("tat18_wp_tuskam6");
 	object oTat18_tusken04 = GetObjectByTag("tat18_tusken04", 0);
 	object object13 = GetObjectByTag("tat18_tusken04", 1);
 	object object15 = GetObjectByTag("tat18_tusken04", 2);
 	object object17 = GetObjectByTag("tat18_tusken04", 3);
 	ChangeToStandardFaction(oTat18_tusken04, 1);
 	ChangeToStandardFaction(object13, 1);
 	ChangeToStandardFaction(object15, 1);
 	ChangeToStandardFaction(object17, 1);
 	AssignCommand(oTat18_tusken04, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmov, 1, 1.0)));
 	AssignCommand(object13, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo2, 1, 1.0)));
 	AssignCommand(object15, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo3, 1, 1.0)));
 	AssignCommand(object17, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo4, 1, 1.0)));
 }

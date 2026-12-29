#include "k_inc_tat"

 void main() {
 	object oTat18_wp_tuskam7 = GetWaypointByTag("tat18_wp_tuskam7");
 	object oTat18_wp_tuskam8 = GetWaypointByTag("tat18_wp_tuskam8");
 	object oTat18_wp_tuskam9 = GetWaypointByTag("tat18_wp_tuskam9");
 	object oTat18_wp_tuskama = GetWaypointByTag("tat18_wp_tuskama");
 	object oTat18_wp_tuskamb = GetWaypointByTag("tat18_wp_tuskamb");
 	object oTat18_wp_tuskamc = GetWaypointByTag("tat18_wp_tuskamc");
 	object oTat18_wp_tuskmov = GetWaypointByTag("tat18_wp_tuskmov");
 	object oTat18_wp_tuskmo2 = GetWaypointByTag("tat18_wp_tuskmo2");
 	object oTat18_wp_tuskmo3 = GetWaypointByTag("tat18_wp_tuskmo3");
 	object oTat18_wp_tuskmo4 = GetWaypointByTag("tat18_wp_tuskmo4");
 	location location1 = GetLocation(oTat18_wp_tuskam7);
 	location location3 = GetLocation(oTat18_wp_tuskam8);
 	location location5 = GetLocation(oTat18_wp_tuskam9);
 	location location7 = GetLocation(oTat18_wp_tuskama);
 	location location9 = GetLocation(oTat18_wp_tuskamb);
 	location location11 = GetLocation(oTat18_wp_tuskamc);
 	object oTat18_tusken04 = CreateObject(1, "tat18_tusken04", location1, 0);
 	object object23 = CreateObject(1, "tat18_tusken04", location3, 0);
 	object object25 = CreateObject(1, "tat18_tusken04", location5, 0);
 	object object27 = CreateObject(1, "tat18_tusken04", location7, 0);
 	AssignCommand(oTat18_tusken04, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmov, 1, 1.0)));
 	AssignCommand(object23, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo2, 1, 1.0)));
 	AssignCommand(object25, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo3, 1, 1.0)));
 	AssignCommand(object27, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo4, 1, 1.0)));
 }

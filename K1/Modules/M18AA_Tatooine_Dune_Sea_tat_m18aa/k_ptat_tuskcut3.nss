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
 	location lLoc = GetLocation(oTat18_wp_tuskam7);
 	location lLoc2 = GetLocation(oTat18_wp_tuskam8);
 	location lLoc3 = GetLocation(oTat18_wp_tuskam9);
 	location lLoc4 = GetLocation(oTat18_wp_tuskama);
 	location lLoc5 = GetLocation(oTat18_wp_tuskamb);
 	location lLoc6 = GetLocation(oTat18_wp_tuskamc);
 	object oTat18_tusken04 = CreateObject(1, "tat18_tusken04", lLoc, 0);
 	object object23 = CreateObject(1, "tat18_tusken04", lLoc2, 0);
 	object object25 = CreateObject(1, "tat18_tusken04", lLoc3, 0);
 	object object27 = CreateObject(1, "tat18_tusken04", lLoc4, 0);
 	AssignCommand(oTat18_tusken04, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmov, 1, 1.0)));
 	AssignCommand(object23, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo2, 1, 1.0)));
 	AssignCommand(object25, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo3, 1, 1.0)));
 	AssignCommand(object27, DelayCommand(1.0, ActionMoveToObject(oTat18_wp_tuskmo4, 1, 1.0)));
 }

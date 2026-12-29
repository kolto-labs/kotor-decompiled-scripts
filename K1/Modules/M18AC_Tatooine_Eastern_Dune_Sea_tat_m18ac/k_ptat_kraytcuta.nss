#include "k_inc_tat"

 void main() {
 	object oTat18_bantha1 = GetObjectByTag("tat18_bantha1", 0);
 	object oTat18_bantha2 = GetObjectByTag("tat18_bantha2", 0);
 	object oTat18_bantha3 = GetObjectByTag("tat18_bantha3", 0);
 	DestroyObject(oTat18_bantha1, 0.0, 1, 0.0);
 	DestroyObject(oTat18_bantha2, 0.0, 1, 0.0);
 	DestroyObject(oTat18_bantha3, 0.0, 1, 0.0);
 }

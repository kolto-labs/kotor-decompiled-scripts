// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	object oMan27_sithmas = GetObjectByTag("man27_sithmas", 0);
 	SetLightsaberPowered(oMan27_sithmas, 1, 1, 0);
 	UT_NPC_InitConversation("man27_node01", "", OBJECT_INVALID);
 }

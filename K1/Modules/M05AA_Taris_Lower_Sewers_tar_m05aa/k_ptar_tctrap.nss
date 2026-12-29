#include "k_inc_utility"

 void main() {
 	object oNPC;
 	object oTar05_wptrash2c;
 	int int1;
 	oNPC = GetObjectByTag("ptar_trapdoor", 0);
 	AssignCommand(oNPC, ActionCloseDoor(oNPC));
 	SetLocked(oNPC, 1);
 	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
 	int1 = 0;
 	while ((int1 < GetPartyMemberCount())) {
 		if (GetIsObjectValid(oNPC = GetPartyMemberByIndex(int1))) {
 			switch (int1) {
 				case 1:
 					oTar05_wptrash2c = GetObjectByTag("tar05_wptrash2a", 0);
 					break;
 				case 2:
 					oTar05_wptrash2c = GetObjectByTag("tar05_wptrash2b", 0);
 					break;
 				default:
 					oTar05_wptrash2c = GetObjectByTag("tar05_wptrash2c", 0);
 					break;
 			}
 			DelayCommand(1.0, AssignCommand(oNPC, ClearAllActions()));
 			DelayCommand(1.0, AssignCommand(oNPC, ActionJumpToObject(oTar05_wptrash2c, 0)));
 		}
 		(int1++);
 	}
 	DelayCommand(1.0, SetGlobalNumber("TAR_TRASHTRAPON", 1));
 	oNPC = OBJECT_SELF;
 	DelayCommand(2.0, AssignCommand(GetObjectByTag("tar05_trashdroid", 0), ActionStartConversation(GetFirstPC(), "tar05_trshcompac", 0, 0, 1, "", "", "", "", "", "")));
 	DelayCommand(1.0, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
 }

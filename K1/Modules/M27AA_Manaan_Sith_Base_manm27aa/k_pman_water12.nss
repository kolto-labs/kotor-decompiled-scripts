// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	OpenAssociatedDoor();
 	if (GetRoomFull("D")) {
 		SetRoomFull("F", 1);
 		SetRoomFull("D", 0);
 	}
 	else {
 		if (GetRoomFull("F")) {
 			SetRoomFull("F", 0);
 			SetRoomFull("D", 1);
 		}
 	}
 	CloseAllWaterDoors();
 	BarkString(OBJECT_INVALID, 32235);
 }

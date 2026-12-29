// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	OpenAssociatedDoor();
 	if (GetRoomFull("B")) {
 		SetRoomFull("D", 1);
 		SetRoomFull("B", 0);
 	}
 	else {
 		if (GetRoomFull("D")) {
 			SetRoomFull("D", 0);
 			SetRoomFull("B", 1);
 		}
 	}
 	CloseAllWaterDoors();
 	BarkString(OBJECT_INVALID, 32235);
 }

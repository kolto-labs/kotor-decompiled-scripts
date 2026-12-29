// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	OpenAssociatedDoor();
 	if (GetRoomFull("C")) {
 		SetRoomFull("E", 1);
 		SetRoomFull("C", 0);
 	}
 	else {
 		if (GetRoomFull("E")) {
 			SetRoomFull("E", 0);
 			SetRoomFull("C", 1);
 		}
 	}
 	CloseAllWaterDoors();
 	BarkString(OBJECT_INVALID, 32235);
 }

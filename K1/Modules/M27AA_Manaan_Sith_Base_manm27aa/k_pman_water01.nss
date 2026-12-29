// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	OpenAssociatedDoor();
 	if (GetRoomFull("A")) {
 		SetRoomFull("C", 1);
 		SetRoomFull("A", 0);
 	}
 	else {
 		if (GetRoomFull("C")) {
 			SetRoomFull("C", 0);
 			SetRoomFull("A", 1);
 		}
 	}
 	CloseAllWaterDoors();
 	BarkString(OBJECT_INVALID, 32235);
 }

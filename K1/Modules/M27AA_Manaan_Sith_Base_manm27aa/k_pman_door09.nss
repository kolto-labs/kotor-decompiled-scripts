// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if (HasNeverTriggered()) {
 		PlaceNPC("man27_seljed6");
 	}
 	DelayCommand(10.0, SignalEvent(OBJECT_SELF, EventUserDefined(20)));
 }

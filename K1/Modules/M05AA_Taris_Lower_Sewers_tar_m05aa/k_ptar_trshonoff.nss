#include "k_inc_utility"
#include "k_inc_debug"

 void main() {
 	object oTar05_trshdoor = GetObjectByTag("tar05_trshdoor", 0);
 	Db_PostString("SWITCHING TRASH", 5, 5, 5.0);
 	ActionPlayAnimation(115, 1.0, 0.0);
 	SetLocked(oTar05_trshdoor, (!GetLocked(oTar05_trshdoor)));
 	ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "");
 }

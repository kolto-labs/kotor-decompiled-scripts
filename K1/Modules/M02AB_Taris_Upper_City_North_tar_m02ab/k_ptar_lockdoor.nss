#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oTar02_lowdoor = GetObjectByTag("tar02_lowdoor", 0);
	if (GetIsObjectValid(oTar02_lowdoor)) {
		Db_PostString("LOCKING DOOR", 5, 5, 5.0);
	}
	AssignCommand(oTar02_lowdoor, ActionCloseDoor(oTar02_lowdoor));
	SetLocked(oTar02_lowdoor, 1);
}

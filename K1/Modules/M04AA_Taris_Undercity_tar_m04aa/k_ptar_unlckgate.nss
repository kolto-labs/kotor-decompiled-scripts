#include "k_inc_utility"

void main() {
	object oTar04_maingate = GetObjectByTag("tar04_maingate", 0);
	SetLocked(oTar04_maingate, 0);
	AssignCommand(oTar04_maingate, ActionOpenDoor(oTar04_maingate));
}

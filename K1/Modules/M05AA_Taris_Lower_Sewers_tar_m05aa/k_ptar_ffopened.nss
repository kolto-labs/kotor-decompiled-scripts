#include "k_inc_utility"

int StartingConditional() {
	object oTar05_forcefield = GetObjectByTag("tar05_forcefield", 0);
	int int1 = GetIsOpen(oTar05_forcefield);
	return int1;
}

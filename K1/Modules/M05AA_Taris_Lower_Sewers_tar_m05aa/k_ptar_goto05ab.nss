#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oTar05_forcefield = GetObjectByTag("tar05_forcefield", 0);
	if ((GetIsOpen(oTar05_forcefield) && GetIsPC(oEntering))) {
		StartNewModule("tar_m05ab", "tar05_sw05ab11", "", "", "", "", "", "");
	}
}

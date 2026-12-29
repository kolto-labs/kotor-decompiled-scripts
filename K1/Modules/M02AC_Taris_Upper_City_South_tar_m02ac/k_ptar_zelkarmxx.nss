#include "k_inc_utility"

void main() {
	if ((GetGlobalNumber("Tar_ZelkaRm") == 2)) {
		SetGlobalNumber("Tar_ZelkaRm", 99);
	}
	UT_PlotMoveObject(GetObjectByTag("tar02_wpzelka", 0), 0);
}

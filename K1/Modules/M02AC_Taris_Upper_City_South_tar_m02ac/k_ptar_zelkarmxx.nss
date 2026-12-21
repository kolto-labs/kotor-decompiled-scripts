#include "k_inc_tar"

void main() {
	if ((GetGlobalNumber("Tar_ZelkaRm") == 2)) {
		SetGlobalNumber("Tar_ZelkaRm", 99);
	}
	TAR_PlotMoveObject(GetObjectByTag("tar02_wpzelka", 0), 0);
}

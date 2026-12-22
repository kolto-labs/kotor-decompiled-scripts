#include "k_inc_util_old"

void PostDebugString(string sMessage, int nX, int nY, float fDuration) {
	AurPostString(sMessage, nX, nY, fDuration);
}

void main() {
	SetGlobalNumber("Tar_VulkarComputer", GetGlobalNumber("Tar_VulkarComputer") | 1);
	int nDoor;
	object oDoor;
	nDoor = 0;
	PostDebugString("UNLOCKING DOORS", 5, 5, 5.0);
	while (GetIsObjectValid(oDoor = GetObjectByTag("ptar_secdoor", nDoor))) {
		PostDebugString("DOOR UNLOCKED", 5, 6, 5.0);
		SetLocked(oDoor, FALSE);
		nDoor++;
	}
}

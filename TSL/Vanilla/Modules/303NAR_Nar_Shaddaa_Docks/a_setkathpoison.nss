#include "k_inc_utility"

void main() {
	object oVoggaThief1 = GetObjectByTag("VoggaThief1", 0);
	object oVoggaThief2 = GetObjectByTag("VoggaThief2", 0);
	SetLocalBoolean(oVoggaThief1, 30, 0);
	SetLocalBoolean(oVoggaThief2, 30, 0);
	int nParam1 = GetScriptParameter(1);
	if ((GetGlobalNumber("303NAR_Kath_Poison") <= nParam1)) {
		SetGlobalNumber("303NAR_Kath_Poison", nParam1);
	}
}

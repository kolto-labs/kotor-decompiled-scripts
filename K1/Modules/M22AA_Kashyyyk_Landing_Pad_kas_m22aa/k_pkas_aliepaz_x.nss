#include "k_inc_kas"

void main() {
	if ((GetLastPazaakResult() == 1)) {
		int nPazaakState = GetKashyyykPazaakStateGlobal();
		SetKashyyykPazaakStateGlobal((nPazaakState + 1));
	}
	AssignCommand(GetObjectByTag("kas22_xxpazaa_01", 0), ActionStartConversation(GetFirstPC(), "kas22_xxpazaa_01", 0, 0, 0, "", "", "", "", "", "", 0));
}

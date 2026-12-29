#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	if (GetLastPazaakResult() == 1) {
		int int2 = GetKashyyykPazaakStateGlobal();
		SetKashyyykPazaakStateGlobal((int2 + 1));
	}
	AssignCommand(GetObjectByTag("kas22_xxpazaa_01", 0), ActionStartConversation(GetFirstPC(), "kas22_xxpazaa_01", 0, 0, 0, "", "", "", "", "", "", 0));
}

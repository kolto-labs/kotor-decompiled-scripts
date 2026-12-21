#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("LEV_AIRLOCKOPEN");
	if ((nGlobal > 0)) {
		Db_PostString(("TIMER - " + IntToString(nGlobal)), 5, 5, 3.0);
		(nGlobal--);
		SetGlobalNumber("LEV_AIRLOCKOPEN", nGlobal);
		if ((nGlobal <= 0)) {
			ApplyEffectToObject(0, EffectDeath(0, 1), GetFirstPC(), 0.0);
		}
	}
}

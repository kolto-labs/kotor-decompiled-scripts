#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_hawk"

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			StopCombat();
			ClearEnemies();
			SignalEvent(GetArea(GetFirstPC()), EventUserDefined(1));
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			break;
		default:
			AurPostString("ERROR on 004EBO slaver attack level!", 5, 15, 10.0);
			break;
	}
}

#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	SetPazzakLastGameLostLocal(1);
	SetPazzakJustPlayedLocal(0);
	if ((GetPazzakGame1WonLocal() == 0)) {
		TakeGoldFromCreature(50, oPC, 0);
	}
	if (((GetPazzakGame1WonLocal() == 1) && (GetPazzakGame2WonLocal() == 0))) {
		TakeGoldFromCreature(200, oPC, 0);
	}
	if ((((GetPazzakGame1WonLocal() == 1) && (GetPazzakGame2WonLocal() == 1)) && (GetPazzakGame3WonLocal() == 0))) {
		TakeGoldFromCreature(500, oPC, 0);
	}
}

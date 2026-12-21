#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	SetPazzakLastGameLostLocal(0);
	SetPazzakJustPlayedLocal(0);
	if ((((GetPazzakGame1WonLocal() == 1) && (GetPazzakGame2WonLocal() == 1)) && (GetPazzakGame3WonLocal() == 0))) {
		GiveGoldToCreature(oPC, 500);
		SetPazzakGame3WonLocal(1);
	}
	if (((GetPazzakGame1WonLocal() == 1) && (GetPazzakGame2WonLocal() == 0))) {
		GiveGoldToCreature(oPC, 200);
		SetPazzakGame2WonLocal(1);
	}
	if ((GetPazzakGame1WonLocal() == 0)) {
		GiveGoldToCreature(oPC, 50);
		SetPazzakGame1WonLocal(1);
	}
}

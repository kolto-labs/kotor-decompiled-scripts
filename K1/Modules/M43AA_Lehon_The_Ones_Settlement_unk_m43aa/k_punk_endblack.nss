#include "k_inc_utility"
#include "k_inc_generic"

int StartingConditional() {
	int int1 = ((((GetGlobalBoolean("Unk_Black_repair") == 1) && (GetGlobalBoolean("Unk_Black_RedRak") == 1)) && (GetGlobalBoolean("Unk_Black_ship") == 1)) && (GetGlobalBoolean("Unk_Black_Temple") == 1));
	return int1;
}

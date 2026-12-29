#include "k_inc_utility"
#include "k_inc_generic"

int StartingConditional() {
	int int1 = ((((GetGlobalBoolean("Unk_Black_repair") == TRUE) && (GetGlobalBoolean("Unk_Black_RedRak") == TRUE)) && (GetGlobalBoolean("Unk_Black_Ship") == TRUE)) && (GetGlobalBoolean("Unk_Black_Temple") == TRUE));
	return int1;
}

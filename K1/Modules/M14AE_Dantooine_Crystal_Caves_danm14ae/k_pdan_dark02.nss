#include "k_inc_dan"

void main() {
	object oPC = GetFirstPC();
	CreateItemOnObject("g_w_sbrcrstl18", oPC, 1);
	BarkString(oPC, 32125);
}

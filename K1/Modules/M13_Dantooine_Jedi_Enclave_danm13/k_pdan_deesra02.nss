#include "k_inc_utility"

int StartingConditional() {
	int int1 = ((GetGlobalNumber("Dan_Planet_Plot") >= 2) && (GetGlobalBoolean("G_Lightside_Plot") == 0));
	return int1;
}

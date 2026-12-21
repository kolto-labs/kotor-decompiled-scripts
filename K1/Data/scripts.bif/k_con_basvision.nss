#include "k_inc_stunt"

int StartingConditional() {
	string string1 = ST_GetCurrentStarmapVisionRender();
	if ((string1 != "")) {
		return 1;
	}
	return 0;
}

#include "k_inc_stunt"

int StartingConditional() {
	string sRender = ST_GetCurrentStarmapVisionRender();
	if ((sRender != "")) {
		return 1;
	}
	return 0;
}

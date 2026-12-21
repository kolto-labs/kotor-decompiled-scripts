#include "k_inc_dan"

int StartingConditional() {
	return (GetGlobalNumber("DAN_PATH_STATE") == JEDI_PATH_SENTINEL);
}

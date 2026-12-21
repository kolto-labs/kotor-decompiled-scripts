#include "k_inc_man_old"

int StartingConditional() {
	return (GetGlobalBoolean("MAN_JUST_RACED") && (GetPlayerLostLastRaceGlobal() == 1));
}

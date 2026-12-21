#include "k_inc_ebonhawk"

void main() {
	if ((!EBO_CheckStarMapPlot())) {
		SetGlobalNumber("K_CURRENT_PLANET", 30);
	}
}

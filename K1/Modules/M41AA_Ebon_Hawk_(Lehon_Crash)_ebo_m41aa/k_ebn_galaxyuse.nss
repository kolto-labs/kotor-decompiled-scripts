#include "k_inc_debug"
#include "k_inc_ebonhawk"

void main() {
	int int1 = EBO_GetCurrentPlanet();
	if ((int1 == (-1))) {
		(int1 == 3);
	}
	int nGlobal = GetGlobalNumber("K_KOTOR_MASTER");
	if ((nGlobal == 10)) {
		SetPlanetAvailable(3, 1);
		SetPlanetSelectable(3, 1);
	}
	if ((nGlobal == 15)) {
		SetPlanetAvailable(5, 1);
		SetPlanetSelectable(5, 1);
		SetPlanetAvailable(6, 1);
		SetPlanetSelectable(6, 1);
		SetPlanetAvailable(7, 1);
		SetPlanetSelectable(7, 1);
		SetPlanetAvailable(4, 1);
		SetPlanetSelectable(4, 1);
	}
	if ((nGlobal == 20)) {
		SetPlanetSelectable(2, 0);
	}
	if ((nGlobal == 30)) {
		SetPlanetSelectable(5, 0);
		SetPlanetSelectable(6, 0);
		SetPlanetSelectable(7, 0);
		SetPlanetSelectable(4, 0);
		SetPlanetAvailable(9, 1);
		SetPlanetSelectable(9, 1);
	}
	if ((nGlobal == 50)) {
		SetPlanetSelectable(9, 0);
		SetPlanetAvailable(10, 1);
		SetPlanetSelectable(10, 1);
	}
	Db_PostString("GALAXY MAP", 5, 5, 5.0);
	DelayCommand(1.0, ShowGalaxyMap(9));
}

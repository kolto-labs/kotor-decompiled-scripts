#include "k_inc_galaxmap_early"

void main() {
	int nSelected = GetSelectedPlanet();
	nSelected = EBO_GetPlanetFrom2DA(nSelected);
	SetGlobalNumber("K_FUTURE_PLANET", nSelected);
	int nCurrent = GetGlobalNumber("K_CURRENT_PLANET");
	int nStarMap = GetGlobalNumber("K_STAR_MAP");
	int nLevCapture = GetGlobalNumber("K_CAPTURE_LEV");
	if (((nStarMap == 40) && (nLevCapture == 5))) {
		ST_PlayLevCaptureStunt();
		SetGlobalNumber("K_CURRENT_PLANET", 40);
	}
	else {
		StartNewModule("ebo_m12aa", ST_GetTakeOffRender(), "8", ST_GetLandingRender(), "", "", "", "");
		SetGlobalNumber("K_CURRENT_PLANET", EBO_GetPlanetFrom2DA(nSelected));
	}
}

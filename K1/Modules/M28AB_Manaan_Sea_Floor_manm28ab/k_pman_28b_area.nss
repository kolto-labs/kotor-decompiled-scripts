#include "k_inc_man_early"

int GetManaanMainPlotVariable() {
	return GetGlobalNumber("MAN_PLANET_PLOT");
 }

void main() {
	if (GetIsPC(GetEnteringObject())) {
		AssignCommand(GetObjectByTag("FirixaFish01", 0), ActionPlayAnimation(204, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FirixaFish02", 0), ActionPlayAnimation(204, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FirixaFish03", 0), ActionPlayAnimation(204, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FirixaFish04", 0), ActionPlayAnimation(204, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FirixaFish05", 0), ActionPlayAnimation(204, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FirixaFish06", 0), ActionPlayAnimation(204, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FirixaFish07", 0), ActionPlayAnimation(204, 1.0, 0.0));
		SetPlayerRestrictMode(1);
		if ((GetGlobalNumber("MAN_PLANET_PLOT") >= 4)) {
			DestroyObject(GetObjectByTag("FirixaFish01", 0), 0.0, 1, 0.0);
			DestroyObject(GetObjectByTag("FirixaFish02", 0), 0.0, 1, 0.0);
			DestroyObject(GetObjectByTag("FirixaFish03", 0), 0.0, 1, 0.0);
			DestroyObject(GetObjectByTag("FirixaFish04", 0), 0.0, 1, 0.0);
			DestroyObject(GetObjectByTag("FirixaFish05", 0), 0.0, 1, 0.0);
			DestroyObject(GetObjectByTag("FirixaFish06", 0), 0.0, 1, 0.0);
			DestroyObject(GetObjectByTag("FirixaFish07", 0), 0.0, 1, 0.0);
		}
		if ((GetManaanMainPlotVariable() >= 3)) {
			object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
			while (GetIsObjectValid(oAreaObject)) {
				if ((GetSubRace(oAreaObject) == 2)) {
					DelayCommand(0.1, DestroyObject(oAreaObject, 0.0, 1, 0.0));
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
		}
	}
 }

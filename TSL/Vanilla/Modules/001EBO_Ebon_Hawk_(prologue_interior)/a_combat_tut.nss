#include "k_inc_utility"

location lSensorSpawn = GetLocation(GetObjectByTag("sp_sensor_droid"));

void SpawnSensorDroid() {
	CreateObject(OBJECT_TYPE_CREATURE, "sensor_droid", lSensorSpawn);
}

void main() {
	int nScene = GetScriptParameter(1);
	int nSceneOption = GetScriptParameter(2);
	object oSensorDroid;
	object oSensorController = GetObjectByTag("cont_sensor_drds", 0);
	int nDroid;
	switch(nScene) {
		case 0:
			AssignCommand(oSensorController, ActionPlayAnimation(202, 1.0, 0.0));
			SpawnSensorDroid();
			DelayCommand(1.0, SpawnSensorDroid());
			DelayCommand(2.0, SpawnSensorDroid());
			DelayCommand(3.0, SpawnSensorDroid());
			DelayCommand(4.0, AssignCommand(oSensorController, ActionPlayAnimation(203, 1.0, 0.0)));
			break;
		case 1:
			SetLocalBoolean(OBJECT_SELF, 60, 1);
			if (GetIsXBox()) {
				DelayCommand(1.0, AssignCommand(oSensorController, ActionStartConversation(GetFirstPC(), "combat", 0, 1, 1, "", "", "", "", "", "", 0, -1, 260, 0)));
			}
			else {
				DelayCommand(1.0, AssignCommand(oSensorController, ActionStartConversation(GetFirstPC(), "combat", 0, 1, 1, "", "", "", "", "", "", 0, 10, 430, 0)));
			}
			break;
		case 2:
			AssignCommand(oSensorController, ActionPlayAnimation(202, 1.0, 0.0));
			SpawnSensorDroid();
			DelayCommand(1.0, SpawnSensorDroid());
			DelayCommand(2.0, SpawnSensorDroid());
			DelayCommand(3.0, SpawnSensorDroid());
			DelayCommand(4.0, AssignCommand(oSensorController, ActionPlayAnimation(203, 1.0, 0.0)));
			SetLocalBoolean(OBJECT_SELF, 60, 1);
			if (GetIsXBox()) {
				DelayCommand(5.0, AssignCommand(oSensorController, ActionStartConversation(GetFirstPC(), "combat", 0, 1, 1, "", "", "", "", "", "", 0, -1, 260, 0)));
			}
			else {
				DelayCommand(5.0, AssignCommand(oSensorController, ActionStartConversation(GetFirstPC(), "combat", 0, 1, 1, "", "", "", "", "", "", 0, 10, 430, 0)));
			}
			break;
		case 3:
			while (nDroid < 4) {
				oSensorDroid = GetObjectByTag("sensor_droid", nDroid);
				ChangeToStandardFaction(oSensorDroid, 1);
				nDroid++;
			}
			nDroid = 0;
			break;
	}
}

#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if (nEvent == 1001) {
	}
	else if (nEvent == 1002) {
	}
	else if (nEvent == 1003) {
	}
	else if (nEvent == 1004) {
	}
	else if (nEvent == 1005) {
	}
	else if (nEvent == 1006) {
		if (GetCurrentHitPoints(OBJECT_SELF) < 5 && !GetLocalBoolean(OBJECT_SELF, 40)) {
			SetLocalBoolean(OBJECT_SELF, 40, TRUE);
			location lExplosion = Location(GetPosition(OBJECT_SELF) + Vector(0.0, 0.0, 1.5), GetFacing(OBJECT_SELF));
			object oSensorController = GetObjectByTag("cont_sensor_drds", 0);
			int nDefeatedDroids = GetLocalNumber(oSensorController, 20);
			AurPostString("iNum = " + IntToString(nDefeatedDroids), 5, 10, 5.0);
			SetLocalNumber(oSensorController, 20, nDefeatedDroids + 1);
			if (nDefeatedDroids == 4) {
				AurPostString("Starting end of combat conversation", 5, 20, 5.0);
				SetLocalBoolean(oSensorController, 45, 1);
				SetLocalNumber(oSensorController, 20, 0);
				if (GetIsXBox()) {
					AssignCommand(oSensorController, ActionStartConversation(GetFirstPC(), "combat", 0, 0, 1, "", "", "", "", "", "", 0, -1, 260, 0));
				}
				else {
					AssignCommand(oSensorController, ActionStartConversation(GetFirstPC(), "combat", 0, 0, 1, "", "", "", "", "", "", 0, 10, 430, 0));
				}
			}
			ApplyEffectAtLocation(0, EffectVisualEffect(4034, 0), lExplosion, 0.0);
			DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0));
			AurPostString("Destroying Sensor ball", 5, 5, 5.0);
		}
	}
	else if (nEvent == 1007) {
	}
	else if (nEvent == 1008) {
	}
	else if (nEvent == 1009) {
	}
	else if (nEvent == 1010) {
	}
	else if (nEvent == 1011) {
	}
	else if (nEvent == HOSTILE_RETREAT) {
			UT_ReturnToBase("wp_homebase");
	}
}

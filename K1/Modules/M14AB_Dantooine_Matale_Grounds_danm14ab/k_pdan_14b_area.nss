#include "k_inc_dan"
#include "k_inc_debug"

void main() {
	int int1;
	int int2 = 3;
	int int3 = (2 - GetNumberOfWanderingKathHounds());
	int nGlobal = GetGlobalNumber("DAN_ROMANCE_PLOT");
	string string1 = "dan14aa_casus";
	string string2 = "dan14_hound";
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (GetLoadFromSaveGame() == 0))) {
		object oDan14_mdroid = GetObjectByTag("dan14_mdroid", 0);
		if (((GetGlobalNumber("DAN_ROMANCE_PLOT") == 7) && GetIsObjectValid(oDan14_mdroid))) {
			DestroyObject(oDan14_mdroid, 0.0, 0, 0.0);
		}
		object oZuulanspeeder;
		if ((GetGlobalNumber("K_Geno_Zuulan") == 1)) {
			Db_PostString("Spawn Speeders", 5, 5, 1.0);
			CreateObject(64, "zuulanspeeder", GetLocation(GetObjectByTag("wp_ZuulanSpeeder", 0)), 0);
			CreateObject(64, "cut_bike", GetLocation(GetObjectByTag("wp_ZuulanBike", 0)), 0);
			object oDan_alarm_wp = GetObjectByTag("dan_alarm_wp", 0);
			vector vPosition = GetPosition(oDan_alarm_wp);
			vector struct4 = Vector(vPosition.x, vPosition.y, (vPosition.z + 0.65000004));
			location location3 = Location(struct4, GetFacing(oDan_alarm_wp));
			CreateObject(64, "dan_alarm", location3, 0);
		}
		if ((GetGlobalNumber("K_Geno_Zuulan") >= 2)) {
			Db_PostString("Destroy Speeder", 5, 5, 1.0);
			oZuulanspeeder = GetObjectByTag("zuulanspeeder", 0);
			if (GetIsObjectValid(oZuulanspeeder)) {
				DestroyObject(oZuulanspeeder, 0.0, 1, 0.0);
			}
		}
		if (((((GetGlobalNumber("DAN_ROMANCE_PLOT") > 0) && (GetGlobalBoolean("DAN_SAND_REFUSE") == 0)) && (GetGlobalBoolean("DAN_DIARY_DONE") == 0)) && HasNeverTriggered())) {
			CreateObject(64, string1, GetLocation(GetObjectByTag(("wp_" + string1), 0)), 0);
			int1 = 1;
			while ((int1 <= int2)) {
				CreateObject(1, string2, GetLocation(GetObjectByTag((("wp_" + string2) + IntToString(int1)), 0)), 0);
				(int1++);
			}
		}
		if ((GetGlobalBoolean("DAN_SAND_REFUSE") && GetIsObjectValid(GetObjectByTag("dan14aa_casus", 0)))) {
			DestroyObject(GetObjectByTag("dan14aa_casus", 0), 0.0, 0, 0.0);
		}
		if ((int3 > 0)) {
			SpawnWanderingKathHound(int3);
		}
	}
}

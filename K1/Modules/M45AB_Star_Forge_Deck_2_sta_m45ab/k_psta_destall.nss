void main() {
	object oPC = GetFirstPC();
	object oSta45b_malak = GetObjectByTag("sta45b_malak", 0);
	object oNearestSithMaster = GetNearestObjectByTag("SithMaster", OBJECT_SELF, 1);
	SetGlobalFadeOut(0.5, 1.0, 0.0, 0.0, 0.0);
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	location lLoc = GetLocation(GetNearestObjectByTag("sta_spawner_1", oPC, 1));
	location lLoc2 = GetLocation(GetNearestObjectByTag("sta_spawner_2", oPC, 1));
	location lLoc3 = GetLocation(GetNearestObjectByTag("sta_spawner_3", oPC, 1));
	location lLoc4 = GetLocation(GetNearestObjectByTag("sta_spawner_4", oPC, 1));
	CreateObject(1, "sta45b_appren001", lLoc, 0);
	CreateObject(1, "sta45b_appren002", lLoc2, 0);
	CreateObject(1, "k_sta_sithtrpenc", lLoc3, 0);
	CreateObject(1, "sta45b_troope001", lLoc4, 0);
	DelayCommand(0.5, DestroyObject(oSta45b_malak, 0.0, 0, 0.0));
	DelayCommand(0.5, DestroyObject(oNearestSithMaster, 0.0, 0, 0.0));
}

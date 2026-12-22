void main() {
	object oSquik = GetObjectByTag("squik", 0);
	object oThugboss = GetObjectByTag("thugboss", 0);
	object oTranthug = GetObjectByTag("tranthug", 0);
	object oTranthug2 = GetObjectByTag("tranthug", 1);
	object oGranthug = GetObjectByTag("granthug", 0);
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			{
				SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
				vector vFacingPoint = GetPositionFromLocation(GetLocation(GetFirstPC()));
				AssignCommand(oGranthug, SetFacingPoint(vFacingPoint));
				SetLockOrientationInDialog(oGranthug, 1);
				vFacingPoint = GetPositionFromLocation(GetLocation(oThugboss));
				AssignCommand(oSquik, SetFacingPoint(vFacingPoint));
				SetLockOrientationInDialog(oSquik, 1);
				vFacingPoint = GetPositionFromLocation(GetLocation(oSquik));
				AssignCommand(oTranthug, SetFacingPoint(vFacingPoint));
				SetLockOrientationInDialog(oTranthug, 1);
				AssignCommand(oTranthug2, SetFacingPoint(vFacingPoint));
				SetLockOrientationInDialog(oTranthug2, 1);
				AssignCommand(oThugboss, SetFacingPoint(vFacingPoint));
				SetLockOrientationInDialog(oThugboss, 1);
			}
			break;
		case 1:
			{
				vector vFacingPoint = GetPositionFromLocation(GetLocation(oThugboss));
				AssignCommand(oGranthug, SetFacingPoint(vFacingPoint));
				SetLockOrientationInDialog(oGranthug, 1);
			}
			break;
		case 2:
			{
				object oDoor_thug_1 = GetObjectByTag("door_thug_1", 0);
				object oDoor_thug_2 = GetObjectByTag("door_thug_2", 0);
				AssignCommand(oDoor_thug_1, ActionCloseDoor(oDoor_thug_1));
				AssignCommand(oDoor_thug_1, ActionLockObject(oDoor_thug_1));
				AssignCommand(oDoor_thug_2, ActionCloseDoor(oDoor_thug_2));
				AssignCommand(oDoor_thug_2, ActionLockObject(oDoor_thug_2));
			}
			break;
		case 3:
			ChangeToStandardFaction(oThugboss, 2);
			ChangeToStandardFaction(oSquik, 4);
			DelayCommand(1.0, AssignCommand(oThugboss, CutsceneAttack(oSquik, 176, 2, 1000)));
			break;
		case 4:
			ChangeToStandardFaction(oThugboss, 1);
			ChangeToStandardFaction(oTranthug, 1);
			ChangeToStandardFaction(oTranthug2, 1);
			ChangeToStandardFaction(oGranthug, 1);
			ExecuteScript("a_force_combat", oThugboss, 0xFFFFFFFF);
			ExecuteScript("a_force_combat", oTranthug, 0xFFFFFFFF);
			ExecuteScript("a_force_combat", oTranthug2, 0xFFFFFFFF);
			ExecuteScript("a_force_combat", oGranthug, 0xFFFFFFFF);
			break;
		case 5:
			break;
	}
}

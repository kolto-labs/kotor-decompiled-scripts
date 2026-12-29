void main() {
	int nParam1 = GetScriptParameter(1);
	object oKathVogga = GetObjectByTag("KathVogga", 0);
	object oTarget = GetObjectByTag("KathVogga", 1);
	object oWp_kath_01 = GetObjectByTag("wp_kath_01", 0);
	object oWp_kath_02 = GetObjectByTag("wp_kath_02", 0);
	object oWp_kath_01drink = GetObjectByTag("wp_kath_01drink", 0);
	object oWp_kath_02drink = GetObjectByTag("wp_kath_02drink", 0);
	if (nParam1 == 1) {
		object oNPC = GetPartyMemberByIndex(0);
		object oMember = GetPartyMemberByIndex(1);
		object oMember2 = GetPartyMemberByIndex(2);
		AssignCommand(oNPC, ClearAllActions());
		AssignCommand(oMember, ClearAllActions());
		AssignCommand(oMember2, ClearAllActions());
		DelayCommand(0.1, AssignCommand(oNPC, ActionForceMoveToObject(GetObjectByTag("wp_jamajuice_after", 0), 0, 1.0, 30.0)));
		DelayCommand(0.1, AssignCommand(oMember, ActionMoveToObject(GetObjectByTag("wp_jamajuice_after", 0), 0, 1.0)));
		DelayCommand(0.1, AssignCommand(oMember2, ActionMoveToObject(GetObjectByTag("wp_jamajuice_after", 0), 0, 1.0)));
	}
	else {
		if (nParam1 == 2) {
			AssignCommand(oKathVogga, ClearAllActions());
			AssignCommand(oTarget, ClearAllActions());
			DelayCommand(0.1, AssignCommand(oKathVogga, ActionForceMoveToLocation(GetLocation(oWp_kath_01drink), 0, 30.0)));
			DelayCommand(0.1, AssignCommand(oTarget, ActionForceMoveToLocation(GetLocation(oWp_kath_02drink), 0, 30.0)));
		}
		else {
			if (nParam1 == 3) {
				AssignCommand(oKathVogga, ClearAllActions());
				AssignCommand(oTarget, ClearAllActions());
				DelayCommand(0.1, AssignCommand(oKathVogga, ActionForceMoveToLocation(GetLocation(oWp_kath_01), 0, 30.0)));
				DelayCommand(0.1, AssignCommand(oTarget, ActionForceMoveToLocation(GetLocation(oWp_kath_02), 0, 30.0)));
			}
			else {
				if (nParam1 == 4) {
					SetOrientOnClick(oKathVogga, 0);
					SetOrientOnClick(oTarget, 0);
					AssignCommand(oKathVogga, ClearAllActions());
					AssignCommand(oTarget, ClearAllActions());
					DelayCommand(0.1, AssignCommand(oKathVogga, ActionPlayAnimation(22, 1.0, (-1.0))));
					DelayCommand(0.1, AssignCommand(oTarget, ActionPlayAnimation(22, 1.0, (-1.0))));
					SetGlobalBoolean("303NAR_Kath_Asleep", 1);
				}
			}
		}
	}
}

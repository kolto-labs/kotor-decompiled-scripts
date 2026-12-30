void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 1:
			{
				object oGeredi = GetObjectByTag("Geredi", 0);
				object oG_warp = GetObjectByTag("g_warp", 0);
				object oG_end = GetObjectByTag("g_end", 0);
				AssignCommand(oGeredi, ClearAllActions());
				AssignCommand(oGeredi, ActionJumpToLocation(GetLocation(oG_warp)));
				AssignCommand(oGeredi, ActionForceMoveToLocation(GetLocation(oG_end), 0, 30.0));
			}
			break;
		case 2:
			{
				object oTarget = GetObjectByTag("Geredi", 0);
				object oTwik = GetObjectByTag("Twik", 0);
				object oT_end = GetObjectByTag("t_end", 0);
				AssignCommand(oTwik, ClearAllActions());
				AssignCommand(oTwik, ActionForceMoveToLocation(GetLocation(oT_end), 0, 30.0));
			}
			break;
		case 3:
			{
				object oTt_end1 = GetObjectByTag("tt_end1", 0);
				object oTt_warp1 = GetObjectByTag("tt_warp1", 0);
				object oTt_end2 = GetObjectByTag("tt_end2", 0);
				object oTt_warp2 = GetObjectByTag("tt_warp2", 0);
				object oTt_1 = GetObjectByTag("tt_1", 0);
				object oTt_2 = GetObjectByTag("tt_2", 0);
				object oTarget2 = GetObjectByTag("Geredi", 0);
				object oTarget3 = GetObjectByTag("Twik", 0);
				vector struct2 = GetPositionFromLocation(GetLocation(oTarget2));
				vector struct4 = GetPositionFromLocation(GetLocation(oTarget3));
				DelayCommand(3.0, AssignCommand(oTarget2, SetFacingPoint(struct4)));
				AssignCommand(oTt_1, ClearAllActions());
				AssignCommand(oTt_1, ActionJumpToLocation(GetLocation(oTt_warp1)));
				AssignCommand(oTt_1, ActionForceMoveToLocation(GetLocation(oTt_end1), 0, 30.0));
				DelayCommand(6.0, AssignCommand(oTt_1, SetFacingPoint(struct2)));
				AssignCommand(oTt_2, ClearAllActions());
				AssignCommand(oTt_2, ActionJumpToLocation(GetLocation(oTt_warp2)));
				AssignCommand(oTt_2, ActionForceMoveToLocation(GetLocation(oTt_end2), 0, 30.0));
				DelayCommand(6.0, AssignCommand(oTt_2, SetFacingPoint(struct2)));
			}
			break;
		case 4:
			{
				object oTarget4 = GetObjectByTag("tt_1", 0);
				object oTarget5 = GetObjectByTag("tt_2", 0);
				object oTarget6 = GetObjectByTag("Geredi", 0);
				object oTarget7 = GetObjectByTag("Twik", 0);
				DestroyObject(oTarget4, 0.0, 0, 0.0, 0);
				DestroyObject(oTarget5, 0.0, 0, 0.0, 0);
				DestroyObject(oTarget7, 0.0, 0, 0.0, 0);
				DestroyObject(oTarget6, 0.0, 0, 0.0, 0);
			}
			break;
		default:
			AurPostString("ERROR with Geredi / Twik cutscene!", 5, 15, 10.0);
			break;
	}
}

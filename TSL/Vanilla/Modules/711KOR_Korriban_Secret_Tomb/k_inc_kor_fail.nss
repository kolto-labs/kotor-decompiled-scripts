void QuestSuccess();

void QuestFail() {
	AurPostString("k_inc_korriban: QuestFail() entered", 10, 13, 10.0);
	object oTarget;
	int nIndex;
	object oDeath_invis = GetObjectByTag("death_invis", 0);
	if (GetIsObjectValid(oDeath_invis)) {
		AssignCommand(oDeath_invis, DelayCommand(0.5, ClearAllActions()));
		AssignCommand(oDeath_invis, DelayCommand(0.5, ActionStartConversation(GetFirstPC(), "pc_death", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
	switch (GetGlobalNumber("711KOR_Vision_Track")) {
		case 1:
			QuestSuccess();
			break;
		case 3:
			QuestSuccess();
			break;
		case 5:
			QuestSuccess();
			break;
		case 7:
			QuestSuccess();
			break;
		case 9:
			QuestSuccess();
			break;
	}
}

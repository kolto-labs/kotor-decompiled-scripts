#include "k_inc_utility"

void sub2(object objectParam1, location locationParam2);

void sub2(object objectParam1, location locationParam2) {
	if (!GetIsObjectValid(objectParam1)) {
		return;
	}
	SetCommandable(1, objectParam1);
	AssignCommand(objectParam1, ClearAllActions());
	AssignCommand(objectParam1, ActionJumpToLocation(locationParam2));
}

void main() {
	object object1;
	object oTar08_hangarc;
	int int1;
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
	ActionPauseConversation();
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(0.8, ActionJumpToObject(GetObjectByTag("tar08_wpdavtour1", 0), 0));
	int1 = 0;
	while (int1 < GetPartyMemberCount()) {
		switch (int1) {
			case 0:
				oTar08_hangarc = GetObjectByTag("tar08_hangara", 0);
				break;
			case 1:
				oTar08_hangarc = GetObjectByTag("tar08_hangarb", 0);
				break;
			default:
				oTar08_hangarc = GetObjectByTag("tar08_hangarc", 0);
				break;
		}
		DelayCommand(0.8, sub2(GetPartyMemberByIndex(int1), GetLocation(oTar08_hangarc)));
		(int1++);
	}
	DelayCommand(1.0, ActionResumeConversation());
	ExecuteScript("k_ptar_revhangar", OBJECT_SELF, 0xFFFFFFFF);
}

#include "k_inc_utility"
#include "k_inc_generic"

void sub3();
void sub1(int intParam1);

void sub3() {
	object oKas23_jaarakspwn = GetWaypointByTag("kas23_jaarakspwn");
	object oKas23_woorwispwn = GetWaypointByTag("kas23_woorwispwn");
	location lLoc = GetLocation(oKas23_jaarakspwn);
	location lLoc2 = GetLocation(oKas23_woorwispwn);
	CreateObject(1, "kas23_jaarak_01", lLoc, 0);
	CreateObject(1, "kas23_woorwil_01", lLoc2, 0);
}

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

void main() {
	object oPC = GetFirstPC();
	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
	sub1(1);
	ActionPauseConversation();
	DelayCommand(2.0, sub3());
	DelayCommand(3.0, SetGlobalFadeIn(0.0, 3.0, 0.0, 0.0, 0.0));
	MusicBackgroundStop(GetArea(OBJECT_SELF));
	MusicBackgroundPlay(GetArea(OBJECT_SELF));
	DelayCommand(3.0, ActionResumeConversation());
}

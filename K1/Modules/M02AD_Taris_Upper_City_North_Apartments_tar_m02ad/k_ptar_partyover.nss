#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_generic"

void sub6();
void sub4(object objectParam1);
void sub2(object objectParam1);

void sub6() {
	Db_PostString(("DRUNK - " + GetTag(OBJECT_SELF)), 5, 5, 5.0);
	ClearAllActions();
	ActionPlayAnimation(26, 1.0, 32000.0);
	SetCommandable(0, OBJECT_SELF);
}

void sub4(object objectParam1) {
	UT_SetTalkedToBooleanFlag(objectParam1, 1);
	AssignCommand(objectParam1, sub6());
}

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oSarna021 = GetObjectByTag("sarna021", 0);
	object oYungenda021 = GetObjectByTag("yungenda021", 0);
	object oTar02_partyf = GetObjectByTag("tar02_partyf", 0);
	object oTar02_partym = GetObjectByTag("tar02_partym", 0);
	object oTar02_partytlkm = GetObjectByTag("tar02_partytlkm", 0);
	object oTar02_partytlkf = GetObjectByTag("tar02_partytlkf", 0);
	UT_SetPlotBooleanFlag(GetNearestObjectByTag("tar02_playmusic", OBJECT_SELF, 1), SW_PLOT_BOOLEAN_01, 0);
	sub2(oSarna021);
	sub2(oYungenda021);
	sub2(oTar02_partyf);
	sub2(oTar02_partym);
	sub2(oTar02_partytlkm);
	sub2(oTar02_partytlkf);
	AssignCommand(oSarna021, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	AssignCommand(oYungenda021, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	AssignCommand(oTar02_partyf, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	AssignCommand(oTar02_partym, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	AssignCommand(oTar02_partytlkm, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	AssignCommand(oTar02_partytlkf, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
	DelayCommand(3.0, sub4(oSarna021));
	DelayCommand(3.0, sub4(oYungenda021));
	DelayCommand(3.0, sub4(oTar02_partyf));
	DelayCommand(3.0, sub4(oTar02_partym));
	DelayCommand(3.0, sub4(oTar02_partytlkm));
	DelayCommand(3.0, sub4(oTar02_partytlkf));
	DelayCommand(6.0, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
	DelayCommand(6.0, SoundObjectStop(GetObjectByTag("tar02_partymusica", 0)));
	SetGlobalFadeOut(2.0, 1.0, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionWait(6.0);
	ActionResumeConversation();
}

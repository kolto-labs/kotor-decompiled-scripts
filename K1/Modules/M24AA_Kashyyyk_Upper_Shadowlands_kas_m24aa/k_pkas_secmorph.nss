#include "k_inc_utility"

object oRulan = GetObjectByTag("Rulan");
object oGlobalPC = GetFirstPC();
object oGlobalPM1 = GetPartyMemberByIndex(1);
object oGlobalPM2 = GetPartyMemberByIndex(2);

#include "k_inc_generic_v1"

void MorphRulan(string sTag, location lFake, int bFirstEffect, int bSecondEffect) {
	int nEffect1;
	int nEffect2;
	object oFake = GetObjectByTag(sTag);
	location lMorph = GetLocation(GetObjectByTag("kas_rulan_morph_jump_wp2"));
	if (bFirstEffect == TRUE) {
		nEffect1 = 1047;
	}
	else {
		nEffect1 = 1046;
	}
	if (bSecondEffect == TRUE) {
		nEffect2 = 1047;
	}
	else {
		nEffect2 = 1046;
	}
	DelayCommand(0.5, PlaySound("v_imp_heal"));
	AssignCommand(oFake, ClearAllActions());
	AssignCommand(oFake, PlayAnimation(ANIMATION_LOOPING_GET_LOW, 0.1, 7.0));
	DelayCommand(0.2, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(nEffect1), lFake));
	DelayCommand(0.8, ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectDisguise(353), oFake));
	DelayCommand(3.0, PlaySound("v_pro_afflict"));
	DelayCommand(0.5, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(nEffect1), lFake));
	DelayCommand(1.4499999, ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(nEffect1), lFake));
	DelayCommand(2.3, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(6002), GetFirstPC()));
	DelayCommand(2.3, PlaySound("c_terantank_bat1"));
	DelayCommand(1.8, AssignCommand(oFake, JumpToLocation(lFake)));
}

void main() {
	string sTag;
	location lFake = GetLocation(GetObjectByTag("kas_rulan_fake_wp"));
	location lOriginal;
	if (GetGlobalNumber("KAS_RULAN_NPC") == 1) {
		sTag = "rulan_carth";
	}
	else if (GetGlobalNumber("KAS_RULAN_NPC") == 2) {
		sTag = "rulan_juhani";
	}
	else if (GetGlobalNumber("KAS_RULAN_NPC") == 3) {
		sTag = "rulan_jolee";
	}
	else if (GetGlobalNumber("KAS_RULAN_NPC") == 4) {
		sTag = "rulan_cand";
	}
	else if (GetGlobalNumber("KAS_RULAN_NPC") == 5) {
		sTag = "rulan_hk47";
	}
	else if (GetGlobalNumber("KAS_RULAN_NPC") == 6) {
		sTag = "rulan_zaalbar";
	}
	else if (GetGlobalNumber("KAS_RULAN_NPC") == 7) {
		sTag = "rulan_mission";
	}
	else {
		sTag = "rulan_bastila";
	}

	lOriginal = GetLocation(GetObjectByTag(sTag));
	AssignCommand(GetObjectByTag(sTag), JumpToLocation(lFake));
	UT_ActionPauseConversation(8.2);
	DelayCommand(2.6, MorphRulan(sTag, lFake, FALSE, FALSE));
	DelayCommand(4.2, SetDialogPlaceableCamera(32));
	DelayCommand(8.1, AssignCommand(GetObjectByTag(sTag), JumpToLocation(lOriginal)));
	DelayCommand(8.2, ChangeToStandardFaction(GetObjectByTag("rulan_ter"), STANDARD_FACTION_HOSTILE_1));
	DelayCommand(8.3, AssignCommand(GetObjectByTag("rulan_ter"), GN_DetermineCombatRound(OBJECT_INVALID)));
	DelayCommand(7.2, SetGlobalFadeIn(1.0, 1.0));
}

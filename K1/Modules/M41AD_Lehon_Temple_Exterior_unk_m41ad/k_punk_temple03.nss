#include "k_inc_utility"

void main() {
	object oWp_partyendjump_0 = GetObjectByTag("wp_partyendjump_0", 0);
	object oWp_partyendjump_1 = GetObjectByTag("wp_partyendjump_1", 0);
	object oWp_partyendjump_2 = GetObjectByTag("wp_partyendjump_2", 0);
	object oJolee = GetObjectByTag("jolee", 0);
	object oJuhani = GetObjectByTag("juhani", 0);
	UT_ActionPauseConversation(3.0);
	DelayCommand(1.0, ApplyEffectAtLocation(0, EffectVisualEffect(3011, 0), GetLocation(GetObjectByTag("unk41_tplshield", 0)), 0.0));
	DelayCommand(1.2, DestroyObject(GetObjectByTag("unk41_tplshield", 0), 0.0, 0, 0.0));
	DelayCommand(1.2, DestroyObject(GetObjectByTag("shieldtrig", 0), 0.0, 0, 0.0));
	DelayCommand(1.2, SoundObjectStop(GetObjectByTag("forcefield", 0)));
	AssignCommand(GetPCSpeaker(), JumpToLocation(GetLocation(oWp_partyendjump_0)));
	AssignCommand(oJolee, JumpToLocation(GetLocation(oWp_partyendjump_1)));
	if (GetIsObjectValid(oJuhani)) {
		AssignCommand(oJuhani, JumpToLocation(GetLocation(oWp_partyendjump_2)));
	}
}

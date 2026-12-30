#include "k_inc_generic"

void main() {
	SetCommandable(1, GetPartyMemberByIndex(0));
	if ((!GN_GetSpawnInCondition(SW_FLAG_AI_OFF))) {
		if ((GetPartyMemberByIndex(0) != OBJECT_SELF)) {
			if (((((IsObjectPartyMember(OBJECT_SELF) && (GetCurrentAction(OBJECT_SELF) != 38)) && (!GetIsConversationActive())) && (!GN_GetSpawnInCondition(SW_FLAG_SPECTATOR_STATE))) && GetCommandable(OBJECT_SELF))) {
				if ((((!GetIsObjectValid(GetAttackTarget(OBJECT_SELF))) && (!GetIsObjectValid(GetAttemptedAttackTarget()))) && (!GetIsObjectValid(GetAttemptedSpellTarget())))) {
					if ((!GetSoloMode())) {
						ClearAllActions();
						ActionFollowLeader();
					}
				}
			}
		}
	}
}

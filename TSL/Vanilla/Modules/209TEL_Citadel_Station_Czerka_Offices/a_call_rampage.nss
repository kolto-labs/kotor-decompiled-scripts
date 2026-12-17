#include "k_inc_generic"

void main() {
	int nParam1 = GetScriptParameter(1);
	object o203_t1n1 = GetObjectByTag("203_t1n1", 0);
	if (GetIsObjectValid(o203_t1n1)) {
		switch (nParam1) {
			case 0:
				AssignCommand(o203_t1n1, ClearAllActions());
				AssignCommand(GetObjectByTag("czerkam", 0), ActionStartConversation(GetFirstPC(), "203t1n12", 0, 1, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
				break;
			case 1:
				ActionPauseConversation();
				{
					object oNPC = GetPartyMemberByIndex(0);
					object oPartyMember = GetPartyMemberByIndex(1);
					object object9 = GetPartyMemberByIndex(2);
					AssignCommand(oNPC, ClearAllActions());
					AssignCommand(oPartyMember, ClearAllActions());
					AssignCommand(object9, ClearAllActions());
					AssignCommand(oNPC, ActionJumpToObject(GetObjectByTag("WP_player1", 0), 1));
					AssignCommand(oPartyMember, ActionJumpToObject(GetObjectByTag("WP_player2", 0), 1));
					AssignCommand(object9, ActionJumpToObject(GetObjectByTag("WP_player3", 0), 1));
					vector struct2 = GetPositionFromLocation(GetLocation(GetObjectByTag("czerkam", 0)));
					AssignCommand(oNPC, ActionDoCommand(SetFacingPoint(struct2)));
					AssignCommand(oPartyMember, ActionDoCommand(SetFacingPoint(struct2)));
					AssignCommand(object9, ActionDoCommand(SetFacingPoint(struct2)));
					ActionResumeConversation();
					object oWP_tiny_attack_1 = GetObjectByTag("WP_tiny_attack_1", 0);
					AssignCommand(o203_t1n1, ActionForceMoveToObject(oWP_tiny_attack_1, 1, 1.0, 30.0));
					object oDead_duck_1 = GetObjectByTag("dead_duck_1", 0);
					if (GetIsObjectValid(oDead_duck_1)) {
						vector struct4 = GetPositionFromLocation(GetLocation(oDead_duck_1));
						AssignCommand(o203_t1n1, ActionDoCommand(SetFacingPoint(struct4)));
						AssignCommand(o203_t1n1, SetLockOrientationInDialog(o203_t1n1, 1));
					}
				}
				break;
			case 2:
				{
					object object19 = GetObjectByTag("dead_duck_1", 0);
					if (GetIsObjectValid(object19)) {
						AssignCommand(o203_t1n1, CutsceneAttack(object19, 217, 1, 1000));
					}
				}
				break;
			case 3:
				{
					object oDead_duck_2 = GetObjectByTag("dead_duck_2", 0);
					if (GetIsObjectValid(oDead_duck_2)) {
						vector struct6 = GetPositionFromLocation(GetLocation(oDead_duck_2));
						AssignCommand(o203_t1n1, ActionDoCommand(SetFacingPoint(struct6)));
						AssignCommand(o203_t1n1, SetLockOrientationInDialog(o203_t1n1, 1));
						vector struct8 = GetPositionFromLocation(GetLocation(GetObjectByTag("203_t1n1", 0)));
						AssignCommand(oDead_duck_2, ActionDoCommand(SetFacingPoint(struct8)));
						AssignCommand(oDead_duck_2, SetLockOrientationInDialog(oDead_duck_2, 1));
						AssignCommand(o203_t1n1, CutsceneAttack(oDead_duck_2, 217, 1, 1000));
					}
				}
				break;
			case 4:
				{
					object oWP_tiny_flees = GetObjectByTag("WP_tiny_flees", 0);
					if (GetIsObjectValid(oWP_tiny_flees)) {
						AssignCommand(o203_t1n1, ClearAllActions());
						vector struct10 = GetPositionFromLocation(GetLocation(GetFirstPC()));
						AssignCommand(o203_t1n1, ActionDoCommand(SetFacingPoint(struct10)));
						DelayCommand(1.0, AssignCommand(o203_t1n1, ActionForceMoveToObject(oWP_tiny_flees, 1, 1.0, 30.0)));
					}
				}
				break;
			case 5:
				{
					object oCzerkam = GetObjectByTag("czerkam", 0);
					AssignCommand(oCzerkam, ActionCloseDoor(oCzerkam));
				}
				break;
			case 6:
				SetGlobalNumber("203TEL_T1N1_Done", 1);
				DestroyObject(o203_t1n1, 0.0, 0, 0.0, 0);
				break;
			case 7:
				{
					vector vFacingPoint = GetPositionFromLocation(GetLocation(GetObjectByTag("203_t1n1", 0)));
					AssignCommand(GetObjectByTag("dead_duck_1", 0), ActionDoCommand(SetFacingPoint(vFacingPoint)));
					AssignCommand(GetObjectByTag("dead_duck_1", 0), SetLockOrientationInDialog(GetObjectByTag("dead_duck_1", 0), 1));
				}
				break;
		}
	}
	else {
		AurPostString("No Tiny around.", 5, 6, 5.0);
	}
}

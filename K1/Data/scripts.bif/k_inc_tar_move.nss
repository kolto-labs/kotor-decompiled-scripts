// Reconstructed party movement shared by Taris scenes.

void TAR_MovePartyMember(object oCompanion, object oWaypoint)
{
	SetCommandable(TRUE, oCompanion);
	AssignCommand(oCompanion, ClearAllActions());
	AssignCommand(oCompanion, ActionMoveToObject(oWaypoint, TRUE, 1.0));
}

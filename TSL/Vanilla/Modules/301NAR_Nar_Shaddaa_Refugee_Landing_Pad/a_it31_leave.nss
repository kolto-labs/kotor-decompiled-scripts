#include "k_inc_generic"

void main() {
	object oIt31 = GetObjectByTag("it31", 0);
	object oWP_move_it31 = GetWaypointByTag("WP_move_it31");
	object oWP_return_it31 = GetWaypointByTag("WP_return_it31");
	if (((!GetIsObjectValid(oWP_move_it31)) || (!GetIsObjectValid(oWP_return_it31)))) {
		AurPostString("object not valid", 5, 7, 10.0);
		return;
	}
	SetGlobalNumber("301NAR_IT31_Leave", 1);
	AssignCommand(oIt31, ClearAllActions());
	AssignCommand(oIt31, SetCreatureAILevel(oIt31, 4));
	AssignCommand(oIt31, ActionForceMoveToObject(oWP_move_it31, 1, 1.0, 30.0));
	AssignCommand(oIt31, ActionJumpToObject(oWP_return_it31, 1));
	object oWP_bike = GetObjectByTag("WP_bike", 0);
	location lLocation = GetLocation(oWP_bike);
	vector struct2 = GetPositionFromLocation(lLocation);
	AssignCommand(oIt31, ActionDoCommand(SetFacingPoint(struct2)));
	AssignCommand(oIt31, ActionPlayAnimation(25, 1.0, (-1.0)));
	AssignCommand(oIt31, ActionDoCommand(ResetCreatureAILevel(oIt31)));
}

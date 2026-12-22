#include "k_inc_kor39"

void PLCAnim() {

	object oPillarBase1 = GetObjectByTag("k39_plc_base1", 0);
	object oPillarBase2 = GetObjectByTag("k39_plc_base2", 0);
	object oPillarBase3 = GetObjectByTag("k39_plc_base3", 0);
	object oPillarLower1 = GetObjectByTag("k39_plc_lower1", 0);
	object oPillarLower2 = GetObjectByTag("k39_plc_lower2", 0);
	object oPillarLower3 = GetObjectByTag("k39_plc_lower3", 0);
	object oPillarUpper1 = GetObjectByTag("k39_plc_upper1", 0);
	object oPillarUpper2 = GetObjectByTag("k39_plc_upper2", 0);
	object oPillarUpper3 = GetObjectByTag("k39_plc_upper3", 0);
	object oPillarTop1 = GetObjectByTag("k39_plc_top1", 0);
	object oPillarTop2 = GetObjectByTag("k39_plc_top2", 0);
	object oPillarTop3 = GetObjectByTag("k39_plc_top3", 0);

	AssignCommand(oPillarBase2, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarBase3, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarLower2, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarLower3, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarUpper2, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarUpper3, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarTop2, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarTop3, ActionPlayAnimation(PILLAR_ANIM_OUT));
	AssignCommand(oPillarBase1, ActionPlayAnimation(PILLAR_ANIM_IN));
	AssignCommand(oPillarLower1, ActionPlayAnimation(PILLAR_ANIM_IN));
	AssignCommand(oPillarUpper1, ActionPlayAnimation(PILLAR_ANIM_IN));
	AssignCommand(oPillarTop1, ActionPlayAnimation(PILLAR_ANIM_IN));
}

void main() {

	object oPillar = GetObjectByTag("k39_plc_pillcomp", 0);

	if ((!UT_GetTalkedToBooleanFlag(oPillar)))
		{
			PLCAnim();
		}
}

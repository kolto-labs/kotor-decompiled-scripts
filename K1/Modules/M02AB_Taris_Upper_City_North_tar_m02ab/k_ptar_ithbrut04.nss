#include "k_inc_utility"
#include "k_inc_debug"

void sub2(object objectParam1);

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oBrutalized021 = GetObjectByTag("Brutalized021", 0);
	Db_PostString("RUN AWAY!!!", 5, 5, 1.0);
	sub2(GetObjectByTag("racistchil021", 0));
	sub2(GetObjectByTag("racistchil022", 0));
	AssignCommand(GetObjectByTag("racistchil021", 0), UT_PlotMoveObject(GetNearestObjectByTag("p_exit", OBJECT_SELF, 1), 1));
	AssignCommand(GetObjectByTag("racistchil022", 0), UT_PlotMoveObject(GetNearestObjectByTag("p_exit", OBJECT_SELF, 1), 1));
	ApplyEffectToObject(0, EffectDeath(0, 1), oBrutalized021, 0.0);
}

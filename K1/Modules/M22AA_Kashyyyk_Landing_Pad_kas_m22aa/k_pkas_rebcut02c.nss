#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oKas22_rebczer_10 = GetObjectByTag("kas22_rebczer_10", 0);
	object oKas22_rebczer_11 = GetObjectByTag("kas22_rebczer_11", 0);
	object oKas22_rebczer_12 = GetObjectByTag("kas22_rebczer_12", 0);
	ChangeToStandardFaction(oKas22_rebczer_10, 1);
	ChangeToStandardFaction(oKas22_rebczer_11, 1);
	ChangeToStandardFaction(oKas22_rebczer_12, 1);
	SetPlotFlag(oKas22_rebczer_10, 0);
	SetPlotFlag(oKas22_rebczer_11, 0);
	SetPlotFlag(oKas22_rebczer_12, 0);
	SetRebelFight2Local(1, OBJECT_SELF);
}

#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oKas22_rebczer_01 = GetObjectByTag("kas22_rebczer_01", 0);
	object oKas22_rebczer_02 = GetObjectByTag("kas22_rebczer_02", 0);
	object oKas22_rebczer_03 = GetObjectByTag("kas22_rebczer_03", 0);
	object oKas22_rebczer_04 = GetObjectByTag("kas22_rebczer_04", 0);
	object oKas22_wookfht_01 = GetObjectByTag("kas22_wookfht_01", 0);
	object oKas22_wookfht_02 = GetObjectByTag("kas22_wookfht_02", 0);
	object oKas22_wookfht_03 = GetObjectByTag("kas22_wookfht_03", 0);
	ChangeToStandardFaction(oKas22_rebczer_01, 1);
	ChangeToStandardFaction(oKas22_rebczer_02, 1);
	ChangeToStandardFaction(oKas22_rebczer_03, 1);
	ChangeToStandardFaction(oKas22_rebczer_04, 1);
	SetPlotFlag(oKas22_rebczer_01, 0);
	SetPlotFlag(oKas22_rebczer_02, 0);
	SetPlotFlag(oKas22_rebczer_03, 0);
	SetRebelFight1Local(1, OBJECT_SELF);
}

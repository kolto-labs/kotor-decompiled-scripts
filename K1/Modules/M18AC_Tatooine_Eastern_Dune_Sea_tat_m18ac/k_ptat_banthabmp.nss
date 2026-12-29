void main() {
	object oTat18_bantha1 = GetObjectByTag("tat18_bantha1", 0);
	object oTat18_bantha2 = GetObjectByTag("tat18_bantha2", 0);
	object oTat18_bantha3 = GetObjectByTag("tat18_bantha3", 0);
	location lLoc = GetLocation(GetObjectByTag("tat18_wp_bantha4", 0));
	location lLoc2 = GetLocation(GetObjectByTag("tat18_wp_bantha5", 0));
	location lLoc3 = GetLocation(GetObjectByTag("tat18_wp_bantha6", 0));
	AssignCommand(oTat18_bantha1, JumpToLocation(lLoc));
	AssignCommand(oTat18_bantha2, JumpToLocation(lLoc2));
	AssignCommand(oTat18_bantha3, JumpToLocation(lLoc3));
}

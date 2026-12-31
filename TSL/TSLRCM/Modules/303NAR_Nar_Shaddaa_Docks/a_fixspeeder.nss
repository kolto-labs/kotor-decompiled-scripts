void main() {
	int nParam1 = GetScriptParameter(1);
	object oAirtaxi = GetObjectByTag("airtaxi", 0);
	vector vPosition = GetPosition(oAirtaxi);
	object oMechanic;
	int nAnimation;
	switch (nParam1) {
		case 1:
			oMechanic = GetObjectByTag("mira", 0);
			nAnimation = 15;
			break;
		case 2:
			oMechanic = GetObjectByTag("hk47", 0);
			nAnimation = 34;
			break;
		case 3:
			oMechanic = GetObjectByTag("atton", 0);
			nAnimation = 15;
			break;
		case 4:
			oMechanic = GetObjectByTag("baodur", 0);
			nAnimation = 15;
			break;
		case 5:
			oMechanic = GetObjectByTag("t3m4", 0);
			nAnimation = 25;
			break;
		default:
		case 0:
			oMechanic = GetFirstPC();
			nAnimation = 15;
	}
	AssignCommand(oMechanic, ClearAllActions());
	AssignCommand(oMechanic, ActionForceMoveToObject(oAirtaxi, 1, 1.0, 30.0));
	AssignCommand(oMechanic, SetFacingPoint(vPosition));
	AssignCommand(oMechanic, ActionPlayAnimation(nAnimation, 1.0, 4.0));
}

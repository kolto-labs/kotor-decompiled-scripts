#include "k_inc_utility"

void main() {
	object oDan_alarm_obj = GetObjectByTag("dan_alarm_obj", 0);
	AssignCommand(oDan_alarm_obj, PlayAnimation(200, 1.0, 0.0));
	SoundObjectPlay(GetObjectByTag("dan_alarm", 0));
}

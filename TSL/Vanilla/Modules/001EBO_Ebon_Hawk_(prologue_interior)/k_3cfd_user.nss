#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
			ClearAllActions();
			ActionPlayAnimation(44, 1.0, 10.0);
		}
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
					if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
						DelayCommand(0.1, ActionPlayAnimation(44, 1.0, 10.0));
					}
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == 1011)) {
												if ((GetLocalBoolean(OBJECT_SELF, 50) == 0)) {
													ClearAllActions();
													ActionPlayAnimation(44, 1.0, 10.0);
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}

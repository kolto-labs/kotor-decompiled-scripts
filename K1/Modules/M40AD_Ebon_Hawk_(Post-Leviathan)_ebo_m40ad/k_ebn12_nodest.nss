int StartingConditional() {
	int nBool = GetGlobalBoolean("K_CURRENT_PLANET");
	if ((((((nBool != 10) || (nBool != 15)) || (nBool != 20)) || (nBool != 25)) || (nBool != 30)) || (nBool != 35)) {
		return 1;
	}
	else {
		if (nBool == 10) {
			if ((((((((GetGlobalBoolean("K_PTAR_SWOOP_POINT_01") || GetGlobalBoolean("K_PTAR_SWOOP_POINT_02")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_03")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_04")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_05")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_06")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_07")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_08")) || GetGlobalBoolean("K_PTAR_SWOOP_POINT_09")) {
				return 0;
			}
		}
		else {
			if (nBool == 15) {
				if ((((GetGlobalBoolean("K_DAN_SWOOP_POINT_01") || GetGlobalBoolean("K_DAN_SWOOP_POINT_02")) || GetGlobalBoolean("K_DAN_SWOOP_POINT_03")) || GetGlobalBoolean("K_DAN_SWOOP_POINT_04")) || GetGlobalBoolean("K_DAN_SWOOP_POINT_05")) {
					return 0;
				}
			}
			else {
				if (nBool == 20) {
				}
				else {
					if (nBool == 25) {
						if ((((GetGlobalBoolean("K_MAN_SWOOP_POINT_01") || GetGlobalBoolean("K_MAN_SWOOP_POINT_02")) || GetGlobalBoolean("K_MAN_SWOOP_POINT_03")) || GetGlobalBoolean("K_MAN_SWOOP_POINT_04")) || GetGlobalBoolean("K_MAN_SWOOP_POINT_05")) {
							return 0;
						}
					}
					else {
						if (nBool == 30) {
							if (((GetGlobalBoolean("K_KOR_SWOOP_POINT_01") || GetGlobalBoolean("K_KOR_SWOOP_POINT_02")) || GetGlobalBoolean("K_KOR_SWOOP_POINT_03")) || GetGlobalBoolean("K_KOR_SWOOP_POINT_04")) {
								return 0;
							}
						}
						else {
							if (nBool == 35) {
							}
						}
					}
				}
			}
		}
	}
	return 1;
}

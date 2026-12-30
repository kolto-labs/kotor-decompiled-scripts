#!/usr/bin/env python3
"""Unit tests for tools/planets.py."""

import unittest

from planets import OTHER, SHARED, planet_for_module, planet_table


class PlanetTests(unittest.TestCase):
    def test_k1_module_codes(self) -> None:
        cases = {
            "M02AB_Taris_Upper_City_North_tar_m02ab": "Taris",
            "M13_Dantooine_Jedi_Enclave_danm13": "Dantooine",
            "M26AA_Manaan_Ahto_West_manm26aa": "Manaan",
            "M33AA_Korriban_Dreshdae_korr_m33aa": "Korriban",
            "M01AA_Endar_Spire_Command_Module_end_m01aa": "Endar Spire",
            "M40AA_Ebon_Hawk_(Pre-Leviathan)_ebo_m40aa": "Ebon Hawk",
            "M40AB_Leviathan_Command_Deck_lev_m40ab": "Leviathan",
            "M41AA_Lehon_Central_Beach_unk_m41aa": "Lehon",
            "M45AC_Star_Forge_Deck_3_sta_m45ac": "Star Forge",
            "M22AA_Kashyyyk_Landing_Pad_kas_m22aa": "Kashyyyk",
            "M17AA_Tatooine_Anchorhead_tat_m17aa": "Tatooine",
            "M12AB_Ebon_Hawk_Turret_m12ab": "Ebon Hawk",
            "M99AA_Yavin_Station_liv_m99aa": "Yavin Station",
        }
        for module, planet in cases.items():
            self.assertEqual(planet_for_module(module), planet, module)

    def test_tsl_prefixes(self) -> None:
        self.assertEqual(planet_for_module("101PER_Peragus_Administration_Level"), "Peragus")
        self.assertEqual(planet_for_module("203TEL_Citadel_Station_Residential_Module_082_East"), "Telos")
        self.assertEqual(planet_for_module("301NAR_Nar_Shaddaa_Refugee_Landing_Pad"), "Nar Shaddaa")
        self.assertEqual(planet_for_module("851NIH_Ravager_Command_Deck"), "Ravager")
        self.assertEqual(planet_for_module("950COR_Coruscant_(cutscene)"), "Coruscant")

    def test_stunts_and_shared(self) -> None:
        self.assertEqual(planet_for_module("STUNT_19_Stunt_Star_Forge_(Jawless_Malak_Cutscene)"), "Star Forge")
        self.assertEqual(planet_for_module("STUNT_50a_Stunt_Dodonna_Flagship_(Break_In_Formation_Cutscene)"), "Space battle")
        for name in ("scripts.bif", "global.rim", "miniglobal.rim", "Scripts", "Override"):
            self.assertEqual(planet_for_module(name), SHARED)
        self.assertEqual(planet_for_module("totally_unknown"), OTHER)

    def test_table_is_ordered_and_indexes_modules(self) -> None:
        mods = ["scripts.bif", "M03AA_Taris_Lower_City_tar_m03aa", "M01AA_Endar_Spire_Command_Module_end_m01aa", "101PER_Peragus_Administration_Level"]
        names, idx = planet_table(mods)
        self.assertEqual(names, ["Endar Spire", "Taris", "Peragus", SHARED])
        self.assertEqual([names[i] for i in idx], [SHARED, "Taris", "Endar Spire", "Peragus"])


if __name__ == "__main__":
    unittest.main()

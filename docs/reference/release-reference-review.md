# Release Reference Review

WP1 final bounded review snapshot, v20261229-0001. Numeric native direct calls and jumps: 0. The inventory records the remaining explicit numeric execution tokens, direct numeric RAM references and immediate I/O operands. Source coordinates are physical ROM plus CPU address.

| ROM | Numeric token cells | Address-only DB bytes |
| --- | ---: | ---: |
| ppq1 | 3 | 6911 |
| ppq2 | 15 | 9159 |
| ppq3 | 15 | 10107 |
| ppq4 | 20 | 12840 |
| ppq5 | 11 | 9567 |
| ppq6 | 2 | 10158 |
| ppq7 | 4 | 10816 |
| ppq8 | 4 | 11848 |
| ppq9 | 12 | 8911 |
| ppq10 | 1 | 12345 |
| ppq11 | 6 | 13391 |
| ppq12 | 1 | 12263 |
| ppq13 | 2 | 7825 |
| ppq14 | 5 | 9049 |
| pps1 | 0 | 2285 |
| pps2 | 22 | 5659 |
| pps3 | 24 | 5051 |
| pps4 | 3 | 7668 |
| pps5 | 3 | 278 |
| pps6 | 76 | 5474 |
| pps7 | 0 | 8192 |
| pps8 | 41 | 5586 |
| pps9 | 113 | 1074 |
| **Total** | **383** | **186457** |

## Token Reference Exceptions

Each target is mapped to its physical range where caller context establishes it. Review ranges enter WP2; existing typed entries receive the semantic naming review in WP3. Switchable addresses reached from fixed ROM require a bank-context trace before alias selection.

### ppq1

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$79EB` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$2630` | `$58B9` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$36C8` | `$5957` | pps2 TERSE encoding or address word (TERSE_COLON_36C8); WP3 semantic naming |

### ppq2

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$794A` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$2630` | `$5B18` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$3E8B` | `$7349`, `$737F`, `$7417`, `$744B` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3EAD` | `$7337`, `$7405` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3EEC` | `$73A8`, `$73BF`, `$73DA`, `$7476`, `$748D`, `$74A8`, `$74BF` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |

### ppq3

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$7852` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$3E8B` | `$4F34`, `$4F61`, `$5AFB`, `$5B2F`, `$6484`, `$64B1` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3EAD` | `$4F24`, `$4F51`, `$5B1F`, `$6474`, `$64A1` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3F38` | `$4E5E`, `$4EC1` | pps2 Byte declaration (review) (PPS2_3F38_3F77); WP2 format review |
| `$866C` | `$50ED` | pps3 TERSE encoding or address word (TERSE_COLON_866C); WP3 semantic naming |

### ppq4

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$72EC` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$2CEB` | `$4D28` | pps2 TERSE encoding or address word (TERSE_COLON_2CEB); WP3 semantic naming |
| `$3E8B` | `$4AA5`, `$4B3C` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3EAD` | `$4A3F`, `$4A95`, `$4AD6`, `$4B2C`, `$555E`, `$556D`, `$558D`, `$559C` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3F38` | `$492F`, `$49DC` | pps2 Byte declaration (review) (PPS2_3F38_3F77); WP2 format review |
| `$3F56` | `$4A4F`, `$4AE6` | pps2 Byte declaration (review) (PPS2_3F38_3F77); WP2 format review |
| `$866C` | `$4D3A`, `$56E1`, `$73A0`, `$73E5` | pps3 TERSE encoding or address word (TERSE_COLON_866C); WP3 semantic naming |

### ppq5

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$6DB8` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$2630` | `$6B47`, `$6B5B`, `$6B6F`, `$6B83`, `$6B9D`, `$6BAF`, `$6BBF`, `$6BD3` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$866C` | `$7928`, `$797C` | pps3 TERSE encoding or address word (TERSE_COLON_866C); WP3 semantic naming |

### ppq6

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$619A`, `$74CC` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |

### ppq7

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$7C95` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$2630` | `$61E1` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$3EAD` | `$6BAA`, `$6C66` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |

### ppq8

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$7CBC` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$2630` | `$5EE4` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$3EAD` | `$4CA6`, `$4D70` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |

### ppq9

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$3E8B` | `$4B15`, `$4B5D` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$3EAD` | `$4AFF`, `$4B0E`, `$4B47`, `$4B56`, `$4CFF`, `$4D73` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |
| `$85C0` | `$40ED`, `$4A53` | pps3 TERSE encoding or address word (ROUND_TERSE_85C0); WP3 semantic naming |
| `$866C` | `$7438`, `$76C5` | pps3 TERSE encoding or address word (TERSE_COLON_866C); WP3 semantic naming |

### ppq10

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$6566` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |

### ppq11

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$6F7E`, `$75F8` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |
| `$6BE0` | `$6EB5`, `$6EDB`, `$7434`, `$745E` | ppq11 Byte declaration (review) (PPQ11_6BAD_6EA1); WP2 format review |

### ppq12

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1608` | `$78CF` | pps1 Byte declaration (review) (PPS1_15F7_19E8); WP2 format review |

### ppq13

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$3E8B` | `$7C51`, `$7C77` | pps2 Byte declaration (review) (PPS2_3E8B_3F1F); WP2 format review |

### ppq14

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$2630` | `$53D5` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$3F38` | `$6D38`, `$6DF7` | pps2 Byte declaration (review) (PPS2_3F38_3F77); WP2 format review |
| `$3F56` | `$6E65`, `$6EDB` | pps2 Byte declaration (review) (PPS2_3F38_3F77); WP2 format review |

### pps2

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$0C3F` | `$26D2`, `$26D8`, `$26DE`, `$26E4` | pps1 TERSE encoding or address word (TERSE_COLON_0C3F); WP3 semantic naming |
| `$0C95` | `$2646` | pps1 Native Z80 mnemonic (NATIVE_0C95); WP3 semantic naming |
| `$1A90` | `$2360` | pps1 Native Z80 mnemonic (NATIVE_1A90); WP3 semantic naming |
| `$1A99` | `$236F` | pps1 Native Z80 mnemonic (NATIVE_1A99); WP3 semantic naming |
| `$1C0A` | `$2348` | pps1 Native Z80 mnemonic (NATIVE_1C0A); WP3 semantic naming |
| `$1E72` | `$2C94` | pps1 Native Z80 mnemonic (NATIVE_1E72); WP3 semantic naming |
| `$1F52` | `$272B` | pps1 TERSE encoding or address word (TERSE_COLON_1F52); WP3 semantic naming |
| `$22AB` | `$22E1` | pps2 Byte declaration (review) (PPS2_22AB_22B9); WP2 format review |
| `$2630` | `$36F5`, `$3706`, `$3718`, `$372C` | pps2 Byte declaration (review) (PPS2_25C9_263E); WP2 format review |
| `$2779` | `$2785` | pps2 Byte declaration (review) (PPS2_2779_2783); WP2 format review |
| `$2954` | `$2C1B` | pps2 Byte declaration (review) (PPS2_2934_2AE0); WP2 format review |
| `$2C64` | `$34BF` | pps2 Byte declaration (review) (PPS2_2C49_2C88); WP2 format review |
| `$361A` | `$36CF` | pps2 Byte declaration (review) (PPS2_3509_36C7); WP2 format review |
| `$3671` | `$36D1` | pps2 Byte declaration (review) (PPS2_3509_36C7); WP2 format review |
| `$3D1C` | `$3DAB` | pps2 TERSE encoding or address word (TERSE_COLON_3D1C); WP3 semantic naming |
| `$3D53` | `$3E37` | pps2 TERSE encoding or address word (TERSE_COLON_3D53); WP3 semantic naming |

### pps3

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$34FB` | `$943F`, `$9483` | pps2 TERSE encoding or address word (TERSE_COLON_34FB); WP3 semantic naming |
| `$830B` | `$94B3` | pps3 TERSE encoding or address word (SOUND_APPLY_PATTERN_82F8); WP3 semantic naming |
| `$8439` | `$851B` | pps3 TERSE encoding or address word (ROUND_TERSE_8439); WP3 semantic naming |
| `$84A6` | `$851D` | pps3 TERSE encoding or address word (ROUND_TERSE_84A6); WP3 semantic naming |
| `$8587` | `$866D` | pps3 TERSE encoding or address word (ROUND_TERSE_8587); WP3 semantic naming |
| `$8626` | `$866F` | pps3 TERSE encoding or address word (ROUND_TERSE_8626); WP3 semantic naming |
| `$86BB` | `$8799` | pps3 TERSE encoding or address word (ROUND_TERSE_86BB); WP3 semantic naming |
| `$8720` | `$879B` | pps3 TERSE encoding or address word (ROUND_TERSE_8720); WP3 semantic naming |
| `$879F` | `$8817` | pps3 TERSE encoding or address word (ROUND_TERSE_879F); WP3 semantic naming |
| `$87E1` | `$8819` | pps3 TERSE encoding or address word (ROUND_TERSE_87E1); WP3 semantic naming |
| `$8816` | `$94D3` | pps3 TERSE encoding or address word (TERSE_COLON_8816); WP3 semantic naming |
| `$8895` | `$896D` | pps3 TERSE encoding or address word (ROUND_TERSE_8895); WP3 semantic naming |
| `$88FA` | `$896F` | pps3 TERSE encoding or address word (ROUND_TERSE_88FA); WP3 semantic naming |
| `$896C` | `$94CD` | pps3 TERSE encoding or address word (TERSE_COLON_896C); WP3 semantic naming |
| `$898B` | `$8B25` | pps3 TERSE encoding or address word (ROUND_TERSE_898B); WP3 semantic naming |
| `$8A51` | `$8B27` | pps3 TERSE encoding or address word (ROUND_TERSE_8A51); WP3 semantic naming |
| `$9318` | `$9415`, `$9456` | pps3 TERSE encoding or address word (TERSE_COLON_9318); WP3 semantic naming |
| `$9322` | `$9419`, `$945A` | pps3 TERSE encoding or address word (TERSE_COLON_9322); WP3 semantic naming |
| `$9363` | `$94AB` | pps3 TERSE encoding or address word (TERSE_COLON_9363); WP3 semantic naming |
| `$9394` | `$94B5` | pps3 TERSE encoding or address word (TERSE_COLON_9394); WP3 semantic naming |
| `$93B1` | `$94D5` | pps3 TERSE encoding or address word (TERSE_COLON_93B1); WP3 semantic naming |

### pps4

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$1C51` | `$BF88` | pps1 Native Z80 mnemonic (NATIVE_1C51); WP3 semantic naming |
| `$1D6B` | `$BF78` | pps1 Native Z80 mnemonic (NATIVE_1D6B); WP3 semantic naming |
| `$8B24` | `$BE56` | pps3 TERSE encoding or address word (TERSE_COLON_8B24); WP3 semantic naming |

### pps5

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$0980` | `$44AD` | pps1 TERSE encoding or address word (TERSE_COLON_0980); WP3 semantic naming |
| `$5870` | `$5946` | pps5 Byte declaration (review) (PPS5_5870_587A); WP2 format review |
| `$58B3` | `$596D` | pps5 Byte declaration (review) (PPS5_58B3_58EC); WP2 format review |

### pps6

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$432E` | `$6651`, `$693D`, `$6A02` | pps5 Native Z80 mnemonic (READ_SERVICE_INPUT_BITS); WP3 semantic naming |
| `$43B7` | `$664F`, `$693F` | pps5 Native Z80 mnemonic (NATIVE_43B7); WP3 semantic naming |
| `$4408` | `$649D`, `$64DF` | pps5 TERSE encoding or address word (TERSE_COLON_4408); WP3 semantic naming |
| `$4413` | `$64BD` | pps5 TERSE encoding or address word (TERSE_COLON_4413); WP3 semantic naming |
| `$446A` | `$6848` | pps5 TERSE encoding or address word (TERSE_COLON_446A); WP3 semantic naming |
| `$451A` | `$63DA` | pps5 TERSE encoding or address word (TERSE_COLON_451A); WP3 semantic naming |
| `$4576` | `$657B`, `$65B4`, `$65ED` | pps5 TERSE encoding or address word (TERSE_COLON_4576); WP3 semantic naming |
| `$45FB` | `$6621`, `$6632` | pps5 TERSE encoding or address word (TERSE_COLON_45FB); WP3 semantic naming |
| `$4698` | `$6ACA`, `$6ADF` | pps5 TERSE encoding or address word (TERSE_COLON_4698); WP3 semantic naming |
| `$46A8` | `$684C` | pps5 TERSE encoding or address word (TERSE_COLON_46A8); WP3 semantic naming |
| `$46E7` | `$6428`, `$6643`, `$6670`, `$6696`, `$693B`, `$6A00`, `$6ADD`, `$6B97` | pps5 TERSE encoding or address word (TERSE_COLON_46E7); WP3 semantic naming |
| `$4770` | `$6A39`, `$6B99`, `$6BD2`, `$6D3F` | pps5 TERSE encoding or address word (TERSE_COLON_4770); WP3 semantic naming |
| `$4782` | `$6935`, `$6A86`, `$6BE1`, `$6D99` | pps5 TERSE encoding or address word (TERSE_COLON_4782); WP3 semantic naming |
| `$4792` | `$6BDF` | pps5 TERSE encoding or address word (TERSE_COLON_4792); WP3 semantic naming |
| `$47BA` | `$6B9E`, `$6BA9`, `$6BCC` | pps5 TERSE encoding or address word (TERSE_COLON_47BA); WP3 semantic naming |
| `$47C5` | `$6DDA` | pps5 TERSE encoding or address word (TERSE_COLON_47C5); WP3 semantic naming |
| `$47DC` | `$6388`, `$652A` | pps5 TERSE encoding or address word (TERSE_COLON_47DC); WP3 semantic naming |
| `$4828` | `$6B8B` | pps5 TERSE encoding or address word (TERSE_COLON_4828); WP3 semantic naming |
| `$4911` | `$663A`, `$6A90`, `$6B12`, `$6B41`, `$6B7A`, `$6C55`, `$6C82`, `$6CAF`, `$6CDE`, `$6D0B`, `$6D3A`, `$6DA1` | pps5 TERSE encoding or address word (TERSE_COLON_4911); WP3 semantic naming |
| `$492C` | `$642A` | pps5 TERSE encoding or address word (TERSE_COLON_492C); WP3 semantic naming |
| `$4A0D` | `$6719` | pps5 TERSE encoding or address word (TERSE_COLON_4A0D); WP3 semantic naming |
| `$4A1C` | `$673A`, `$6751`, `$6768`, `$677F`, `$67AA` | pps5 TERSE encoding or address word (TERSE_COLON_4A1C); WP3 semantic naming |
| `$4A30` | `$6701` | pps5 TERSE encoding or address word (TERSE_COLON_4A30); WP3 semantic naming |
| `$4A45` | `$67E1`, `$67EF`, `$67FB`, `$6809`, `$6815`, `$6829`, `$6835`, `$6841` | pps5 TERSE encoding or address word (TERSE_COLON_4A45); WP3 semantic naming |
| `$4A4E` | `$6703` | pps5 TERSE encoding or address word (TERSE_COLON_4A4E); WP3 semantic naming |
| `$4B19` | `$678F`, `$67BA` | pps5 TERSE encoding or address word (TERSE_COLON_4B19); WP3 semantic naming |
| `$4B79` | `$6791`, `$67BC` | pps5 TERSE encoding or address word (TERSE_COLON_4B79); WP3 semantic naming |
| `$4D7F` | `$6465` | pps5 TERSE encoding or address word (TERSE_COLON_4D7F); WP3 semantic naming |

### pps8

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$216D` | `$B07C`, `$B0B0`, `$B0D5`, `$B8FF` | pps2 Byte declaration (review) (PPS2_20E4_2185); WP2 format review |
| `$21A2` | `$B95D`, `$BDEE` | pps2 Native Z80 mnemonic (NATIVE_21A2); WP3 semantic naming |
| `$2290` | `$BBCC`, `$BEA5`, `$BEE0` | pps2 TERSE encoding or address word (TERSE_COLON_2290); WP3 semantic naming |
| `$22AB` | `$B754` | pps2 Byte declaration (review) (PPS2_22AB_22B9); WP2 format review |
| `$2329` | `$B778`, `$B7A9`, `$BD32`, `$BD64`, `$BD8A` | pps2 TERSE encoding or address word (TERSE_COLON_2329); WP3 semantic naming |
| `$2784` | `$BBD0`, `$BEE4`, `$BF20` | pps2 TERSE encoding or address word (TERSE_COLON_2784); WP3 semantic naming |
| `$2789` | `$BBA3`, `$BCD7` | pps2 TERSE encoding or address word (TERSE_COLON_2789); WP3 semantic naming |
| `$33BC` | `$B0F2` | pps2 TERSE encoding or address word (TERSE_COLON_33BC); WP3 semantic naming |
| `$34B1` | `$BBB9`, `$BE9B`, `$BF16` | pps2 TERSE encoding or address word (TERSE_COLON_34B1); WP3 semantic naming |
| `$34C3` | `$BE9D`, `$BED6`, `$BF18` | pps2 TERSE encoding or address word (TERSE_COLON_34C3); WP3 semantic naming |
| `$359F` | `$B0E8`, `$B0F0` | pps2 Byte declaration (review) (PPS2_3509_36C7); WP2 format review |
| `$36C8` | `$B794`, `$B932`, `$BD9C` | pps2 TERSE encoding or address word (TERSE_COLON_36C8); WP3 semantic naming |
| `$36D5` | `$AFF6`, `$B8B9` | pps2 TERSE encoding or address word (TERSE_COLON_36D5); WP3 semantic naming |
| `$B63B` | `$B673`, `$B6B6` | pps8 TERSE encoding or address word (TERSE_COLON_B63B); WP3 semantic naming |
| `$B83B` | `$B896`, `$B8A9` | pps8 TERSE encoding or address word (TERSE_COLON_B83B); WP3 semantic naming |
| `$B9FF` | `$BBA1` | pps8 TERSE encoding or address word (TERSE_COLON_B9FF); WP3 semantic naming |
| `$BA31` | `$BBCE` | pps8 TERSE encoding or address word (CORRECT_FEEDBACK_AXIS_ANIMATION); WP3 semantic naming |
| `$BBE8` | `$BEE2` | pps8 TERSE encoding or address word (MAIN_APPLICATION_AXIS_ANIMATION); WP3 semantic naming |

### pps9

| Target | Source cells | Target observation / follow-up |
| --- | --- | --- |
| `$0980` | `$DE2E` | pps1 TERSE encoding or address word (TERSE_COLON_0980); WP3 semantic naming |
| `$0C32` | `$C77C` | pps1 Native Z80 mnemonic (NATIVE_0C32); WP3 semantic naming |
| `$1D19` | `$CC91` | pps1 Native Z80 mnemonic (NATIVE_1D19); WP3 semantic naming |
| `$1F72` | `$DCAD` | pps1 TERSE encoding or address word (TERSE_COLON_1F72); WP3 semantic naming |
| `$20AE` | `$D5AE`, `$D5B4` | pps2 Native Z80 mnemonic (NATIVE_20AE); WP3 semantic naming |
| `$20BC` | `$CC09` | pps2 Native Z80 mnemonic (NATIVE_20BC); WP3 semantic naming |
| `$216D` | `$C27B`, `$C2A1`, `$CC26`, `$D7D4`, `$DC5B` | pps2 Byte declaration (review) (PPS2_20E4_2185); WP2 format review |
| `$21A2` | `$D032`, `$DD8C` | pps2 Native Z80 mnemonic (NATIVE_21A2); WP3 semantic naming |
| `$2290` | `$C8F6`, `$D604` | pps2 TERSE encoding or address word (TERSE_COLON_2290); WP3 semantic naming |
| `$22AB` | `$C4C8`, `$CDEF`, `$D1C0`, `$D1E3`, `$D242` | pps2 Byte declaration (review) (PPS2_22AB_22B9); WP2 format review |
| `$2784` | `$C900`, `$D36B`, `$D60E` | pps2 TERSE encoding or address word (TERSE_COLON_2784); WP3 semantic naming |
| `$2789` | `$D5EA` | pps2 TERSE encoding or address word (TERSE_COLON_2789); WP3 semantic naming |
| `$33BC` | `$C4BC` | pps2 TERSE encoding or address word (TERSE_COLON_33BC); WP3 semantic naming |
| `$34A8` | `$C490`, `$C4AC`, `$D14A` | pps2 TERSE encoding or address word (TERSE_COLON_34A8); WP3 semantic naming |
| `$34B1` | `$C8E6`, `$D351`, `$D5FA` | pps2 TERSE encoding or address word (TERSE_COLON_34B1); WP3 semantic naming |
| `$34C3` | `$C8E8`, `$D353`, `$D5FC` | pps2 TERSE encoding or address word (TERSE_COLON_34C3); WP3 semantic naming |
| `$3509` | `$D257` | pps2 Byte declaration (review) (PPS2_3509_36C7); WP2 format review |
| `$3564` | `$D24D` | pps2 Byte declaration (review) (PPS2_3509_36C7); WP2 format review |
| `$359F` | `$C596`, `$C59E`, `$CC66`, `$CE93` | pps2 Byte declaration (review) (PPS2_3509_36C7); WP2 format review |
| `$36C8` | `$CACB` | pps2 TERSE encoding or address word (TERSE_COLON_36C8); WP3 semantic naming |
| `$36D5` | `$C4AA`, `$C9DD` | pps2 TERSE encoding or address word (TERSE_COLON_36D5); WP3 semantic naming |
| `$82E9` | `$C9E5` | Bank/context or target range trace; WP2 |
| `$8302` | `$CA08` | Bank/context or target range trace; WP2 |
| `$841E` | `$D3C1` | Bank/context or target range trace; WP2 |
| `$851A` | `$CD72` | Bank/context or target range trace; WP2 |
| `$866C` | `$CE33` | Bank/context or target range trace; WP2 |
| `$8798` | `$CB23` | Bank/context or target range trace; WP2 |
| `$9149` | `$CE40` | Bank/context or target range trace; WP2 |
| `$9207` | `$D1C2`, `$D244` | Bank/context or target range trace; WP2 |
| `$927F` | `$D11C`, `$D27B` | Bank/context or target range trace; WP2 |
| `$928D` | `$D16A` | Bank/context or target range trace; WP2 |
| `$BDA9` | `$C4CA`, `$D1E5` | Bank/context or target range trace; WP2 |
| `$BFC9` | `$C091` | Bank/context or target range trace; WP2 |
| `$BFDB` | `$C08F` | Bank/context or target range trace; WP2 |
| `$C032` | `$C0EA`, `$C1A2` | pps9 TERSE encoding or address word (TERSE_COLON_C032); WP3 semantic naming |
| `$C606` | `$C6A8`, `$C795`, `$C7B1`, `$C7CB`, `$C84A`, `$C850`, `$C860` | pps9 TERSE encoding or address word (TERSE_COLON_C606); WP3 semantic naming |
| `$CB66` | `$CC10` | pps9 Native Z80 mnemonic (NATIVE_CB66); WP3 semantic naming |
| `$CE48` | `$D1A8`, `$D215` | pps9 TERSE encoding or address word (TERSE_COLON_CE48); WP3 semantic naming |
| `$CEC8` | `$CFF7` | pps9 TERSE encoding or address word (SELECT_RANDOM_POPULATED_QUESTION_BANK); WP3 semantic naming |
| `$CEF9` | `$D2C3`, `$D2F8` | pps9 TERSE encoding or address word (TERSE_COLON_CEF9); WP3 semantic naming |
| `$CF02` | `$CFF5` | pps9 TERSE encoding or address word (TERSE_COLON_CF02); WP3 semantic naming |
| `$CF33` | `$CFF9` | pps9 TERSE encoding or address word (TERSE_COLON_CF33); WP3 semantic naming |
| `$CF48` | `$D001` | pps9 TERSE encoding or address word (TERSE_COLON_CF48); WP3 semantic naming |
| `$CF59` | `$D013` | pps9 TERSE encoding or address word (TERSE_COLON_CF59); WP3 semantic naming |
| `$CFA1` | `$D019` | pps9 TERSE encoding or address word (TERSE_COLON_CFA1); WP3 semantic naming |
| `$D027` | `$D10C` | pps9 TERSE encoding or address word (TERSE_COLON_D027); WP3 semantic naming |
| `$D036` | `$D10A` | pps9 TERSE encoding or address word (TERSE_COLON_D036); WP3 semantic naming |
| `$D0B0` | `$D293` | pps9 TERSE encoding or address word (TERSE_COLON_D0B0); WP3 semantic naming |
| `$D0E0` | `$D34F` | pps9 Native Z80 mnemonic (NATIVE_D0E0); WP3 semantic naming |
| `$D0E5` | `$D11E` | pps9 TERSE encoding or address word (TERSE_COLON_D0E5); WP3 semantic naming |
| `$D612` | `$DD62`, `$DE2C`, `$DE6D` | pps9 TERSE encoding or address word (TERSE_COLON_D612); WP3 semantic naming |
| `$D628` | `$DD74` | pps9 TERSE encoding or address word (TERSE_COLON_D628); WP3 semantic naming |
| `$D740` | `$DE8D` | pps9 TERSE encoding or address word (TERSE_COLON_D740); WP3 semantic naming |
| `$D752` | `$DC1A`, `$DC86` | pps9 TERSE encoding or address word (TERSE_COLON_D752); WP3 semantic naming |
| `$D781` | `$DB55`, `$DC12`, `$DCA9` | pps9 TERSE encoding or address word (TERSE_COLON_D781); WP3 semantic naming |
| `$D7A1` | `$DB50`, `$DB85` | pps9 TERSE encoding or address word (TERSE_COLON_D7A1); WP3 semantic naming |
| `$D7B2` | `$DB4A`, `$DB9D` | pps9 TERSE encoding or address word (TERSE_COLON_D7B2); WP3 semantic naming |
| `$D7EB` | `$DC62`, `$DCB2` | pps9 TERSE encoding or address word (TERSE_COLON_D7EB); WP3 semantic naming |
| `$D804` | `$DE39` | pps9 TERSE encoding or address word (TERSE_COLON_D804); WP3 semantic naming |
| `$D82B` | `$D876` | pps9 TERSE encoding or address word (TERSE_COLON_D82B); WP3 semantic naming |
| `$D838` | `$D8B7` | pps9 TERSE encoding or address word (TERSE_COLON_D838); WP3 semantic naming |
| `$D845` | `$D862`, `$D8A3` | pps9 TERSE encoding or address word (TERSE_COLON_D845); WP3 semantic naming |
| `$D8C6` | `$DDEA` | pps9 TERSE encoding or address word (TERSE_COLON_D8C6); WP3 semantic naming |
| `$DA16` | `$DE8F`, `$DE9B` | pps9 TERSE encoding or address word (TERSE_COLON_DA16); WP3 semantic naming |
| `$DA1D` | `$DA37`, `$DA45` | pps9 Byte declaration (review) (PPS9_DA1D_DA21); WP2 format review |
| `$DAD3` | `$DD8E`, `$DE3F` | pps9 TERSE encoding or address word (TERSE_COLON_DAD3); WP3 semantic naming |

## Numeric RAM Operands

866 direct native memory operands or explicitly adjacent TERSE LIT/memory-word operands. Each address requires a field-role trace or selection among established aliases. Semantic naming proceeds with the associated data and source review.

### ppq1

| RAM operand / form | Source cells |
| --- | --- |
| `$F2E3 / TERSE memory operand` | `$796C`, `$7981` |
| `$F2E4 / TERSE memory operand` | `$7994`, `$7A9F`, `$7AD1` |
| `$F2F3 / TERSE memory operand` | `$75E3` |
| `$F2F4 / TERSE memory operand` | `$7471` |
| `$F2F5 / TERSE memory operand` | `$73E7` |
| `$F2F6 / TERSE memory operand` | `$7365`, `$737F`, `$738D`, `$73B3` |
| `$F2F7 / TERSE memory operand` | `$736B`, `$73CC` |
| `$F2F8 / TERSE memory operand` | `$72F1`, `$7352` |
| `$F2F9 / TERSE memory operand` | `$7A14` |
| `$F2FC / TERSE memory operand` | `$4F18`, `$4FC3` |
| `$F2FD / TERSE memory operand` | `$4EC9`, `$4F6E`, `$4FB0` |
| `$F5FE / TERSE memory operand` | `$72EB`, `$7305`, `$7313`, `$7339` |
| `$F6E8 / TERSE memory operand` | `$7A60` |

### ppq2

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F9 / TERSE memory operand` | `$5CDA`, `$5CF9` |
| `$F2FA / TERSE memory operand` | `$5CE0`, `$5CFF`, `$5DB0`, `$5DDB`, `$5E06`, `$5E4B`, `$5E76`, `$5EA1` |
| `$F2FB / TERSE memory operand` | `$5CE9`, `$5D08`, `$5D11`, `$5D1C`, `$5D27`, `$5D3A`, `$5D45`, `$5D58`, `$5D63`, `$5D76`, `$5D81` |
| `$F2FC / TERSE memory operand` | `$5B23` |
| `$F2FD / TERSE memory operand` | `$5780`, `$57C0`, `$57CD` |

### ppq3

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F2 / TERSE memory operand` | `$734F`, `$739F`, `$73B5` |
| `$F2F3 / TERSE memory operand` | `$7349`, `$7379`, `$7385`, `$7391`, `$73E5` |
| `$F2F4 / TERSE memory operand` | `$728D`, `$72DD`, `$72F3` |
| `$F2F5 / TERSE memory operand` | `$7287`, `$72B7`, `$72C3`, `$72CF`, `$7323` |
| `$F2F6 / TERSE memory operand` | `$5A6C`, `$5A8D` |
| `$F2F7 / TERSE memory operand` | `$59DB`, `$5A13`, `$5A1F`, `$5A2B`, `$5A66` |
| `$F2F8 / TERSE memory operand` | `$59A7`, `$59C8` |
| `$F2F9 / TERSE memory operand` | `$5923`, `$594E`, `$595A`, `$5966`, `$59A1` |
| `$F2FA / TERSE memory operand` | `$4E2F`, `$4E3B`, `$4E47`, `$4ECB`, `$4EFB` |
| `$F2FB / TERSE memory operand` | `$4E14`, `$4EC5`, `$4ED5`, `$4F0C` |
| `$F2FC / TERSE memory operand` | `$4DDE`, `$4DEA`, `$4DF6`, `$4E68`, `$4E98` |
| `$F2FD / TERSE memory operand` | `$4DC3`, `$4E62`, `$4E72`, `$4EA9` |
| `$F6E7 / TERSE memory operand` | `$50E1`, `$788B` |
| `$F6E8 / TERSE memory operand` | `$50DB`, `$7885` |

### ppq4

| RAM operand / form | Source cells |
| --- | --- |
| `$F2EE / TERSE memory operand` | `$7288`, `$730E` |
| `$F2EF / TERSE memory operand` | `$726D`, `$7360` |
| `$F2F0 / TERSE memory operand` | `$72C9`, `$7331` |
| `$F2F6 / TERSE memory operand` | `$54CE`, `$54DC`, `$5526` |
| `$F2F7 / TERSE memory operand` | `$5546` |
| `$F2F8 / TERSE memory operand` | `$543F`, `$544D`, `$54A3` |
| `$F2F9 / TERSE memory operand` | `$54C3` |
| `$F2FA / TERSE memory operand` | `$49AD`, `$49B9`, `$49C5`, `$49E6`, `$4A16` |
| `$F2FB / TERSE memory operand` | `$4992`, `$49E0`, `$49F0`, `$4A27` |
| `$F2FC / TERSE memory operand` | `$48F3`, `$48FF`, `$490B`, `$4939`, `$4969` |
| `$F2FD / TERSE memory operand` | `$48D8`, `$4933`, `$4943`, `$497A` |
| `$F6E7 / TERSE memory operand` | `$4D79`, `$4DCE`, `$4E0F`, `$573B`, `$579B`, `$57EE`, `$735A` |
| `$F6E8 / TERSE memory operand` | `$56E5`, `$7354` |

### ppq5

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F7 / TERSE memory operand` | `$6D4C` |
| `$F2F9 / TERSE memory operand` | `$6E00`, `$6E0D` |
| `$F2FF / TERSE memory operand` | `$4031`, `$428D` |
| `$F5FE / TERSE memory operand` | `$66C7` |
| `$F6E7 / TERSE memory operand` | `$6DFA`, `$7889` |
| `$F6E8 / TERSE memory operand` | `$6DF4`, `$7883` |

### ppq6

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F9 / TERSE memory operand` | `$73E4`, `$7456` |
| `$F2FB / TERSE memory operand` | `$612F`, `$6144` |
| `$F2FC / TERSE memory operand` | `$6124`, `$617F`, `$61B9` |
| `$F2FF / TERSE memory operand` | `$4031`, `$428D` |
| `$F6E7 / TERSE memory operand` | `$61FF`, `$6284`, `$62DB` |
| `$F6EB / TERSE memory operand` | `$7538` |

### ppq7

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F3 / TERSE memory operand` | `$7C00`, `$7C1B`, `$7C21`, `$7C3B`, `$7C55` |
| `$F2F4 / TERSE memory operand` | `$622F`, `$6288`, `$62EA` |
| `$F2F6 / TERSE memory operand` | `$6276`, `$629C`, `$62A6`, `$636B` |
| `$F2F8 / TERSE memory operand` | `$626E`, `$62AC`, `$62B6`, `$6345` |
| `$F2FA / TERSE memory operand` | `$6246`, `$62BC`, `$62C6`, `$6306` |
| `$F6E7 / TERSE memory operand` | `$7CEF` |

### ppq8

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F6 / TERSE memory operand` | `$4E07`, `$4E21`, `$4E2F`, `$4E55` |
| `$F2F7 / TERSE memory operand` | `$4E0D`, `$4E6E` |
| `$F2F8 / TERSE memory operand` | `$4D8D`, `$4DA7`, `$4DB5`, `$4DDB` |
| `$F2F9 / TERSE memory operand` | `$4D93`, `$4DF4` |
| `$F2FA / TERSE memory operand` | `$4BBE`, `$4BDF` |
| `$F2FB / TERSE memory operand` | `$4B3B`, `$4B64`, `$4B70`, `$4B7C`, `$4BB8` |
| `$F2FC / TERSE memory operand` | `$4B07`, `$4B28` |
| `$F2FD / TERSE memory operand` | `$4A84`, `$4AAD`, `$4AB9`, `$4AC5`, `$4B01` |
| `$F6E7 / TERSE memory operand` | `$7D10` |

### ppq9

| RAM operand / form | Source cells |
| --- | --- |
| `$F2FD / TERSE memory operand` | `$4C62`, `$4C70`, `$4CC7`, `$4DB6` |
| `$F2FE / TERSE memory operand` | `$4CE7`, `$4DD6` |
| `$F2FF / TERSE memory operand` | `$4C57`, `$4D62` |
| `$F5F6 / TERSE memory operand` | `$400C`, `$4153`, `$49E1`, `$4A8D` |
| `$F5F7 / TERSE memory operand` | `$4012`, `$4159`, `$41D0`, `$41FC`, `$4228`, `$49E7`, `$4A22`, `$4A93`, `$4AC8` |
| `$F5F8 / TERSE memory operand` | `$401B`, `$4162`, `$416B`, `$4176`, `$4189`, `$4194`, `$49F0`, `$4A9C` |
| `$F5F9 / TERSE memory operand` | `$402B`, `$4988` |
| `$F5FA / TERSE memory operand` | `$4031`, `$40D7`, `$4103`, `$412F`, `$498E`, `$49BD`, `$4A69` |
| `$F5FB / TERSE memory operand` | `$403A`, `$4043`, `$404E`, `$4061`, `$406C`, `$407F`, `$408A`, `$409D`, `$40A8`, `$4945`, `$4950`, `$4963`, `$496E`, `$4998` |
| `$F5FE / TERSE memory operand` | `$4BDF`, `$4BED`, `$4C37`, `$4D42` |
| `$F6E7 / TERSE memory operand` | `$7221`, `$743C`, `$7484`, `$76C1`, `$793C`, `$7BD7` |
| `$F6E8 / TERSE memory operand` | `$7BDD` |

### ppq10

| RAM operand / form | Source cells |
| --- | --- |
| `$F2FD / TERSE memory operand` | `$64FD`, `$6574`, `$65BC`, `$6620`, `$666E` |
| `$F6E8 / TERSE memory operand` | `$770F` |

### ppq11

| RAM operand / form | Source cells |
| --- | --- |
| `$F6E7 / TERSE memory operand` | `$7021` |

### ppq12

| RAM operand / form | Source cells |
| --- | --- |
| `$F2FC / TERSE memory operand` | `$788A`, `$7928`, `$7983`, `$79D2` |
| `$F2FD / TERSE memory operand` | `$7779` |
| `$F6DD / TERSE memory operand` | `$78AC` |

### ppq13

| RAM operand / form | Source cells |
| --- | --- |
| `$F2FC / TERSE memory operand` | `$7B8B`, `$7B91`, `$7BB6`, `$7BCE` |
| `$F2FD / TERSE memory operand` | `$7B17`, `$7B1D`, `$7B42`, `$7B5A` |

### ppq14

| RAM operand / form | Source cells |
| --- | --- |
| `$F2F6 / TERSE memory operand` | `$6DA6`, `$6DB2`, `$6DBE`, `$6DFB`, `$6E0C`, `$6E35` |
| `$F2F7 / TERSE memory operand` | `$6DCF`, `$6E16`, `$6E4D` |
| `$F2F8 / TERSE memory operand` | `$6CEE`, `$6CFA`, `$6D06`, `$6D3C`, `$6D4D`, `$6D76` |
| `$F2F9 / TERSE memory operand` | `$6D17`, `$6D57`, `$6D8E` |
| `$F2FA / TERSE memory operand` | `$498C`, `$49AD` |
| `$F2FB / TERSE memory operand` | `$4909`, `$4932`, `$493E`, `$494A`, `$4986` |
| `$F2FC / TERSE memory operand` | `$48D5`, `$48F6` |
| `$F2FD / TERSE memory operand` | `$4852`, `$487B`, `$4887`, `$4893`, `$48CF` |
| `$F6DD / TERSE memory operand` | `$62D1` |
| `$F6E7 / TERSE memory operand` | `$5697`, `$56E7`, `$5730` |

### pps1

| RAM operand / form | Source cells |
| --- | --- |
| `$E14C / native direct` | `$06AA` |
| `$E14E / native direct` | `$069E` |
| `$E196 / native direct` | `$07C0` |
| `$E1D5 / native direct` | `$0786` |
| `$E1DD / native direct` | `$07EE` |
| `$E1FC / native direct` | `$077C` |
| `$E1FF / native direct` | `$0761` |
| `$FDAA / TERSE memory operand` | `$1F6C`, `$1F78`, `$1F84` |
| `$FDAB / native direct` | `$1AC4`, `$1AE8` |
| `$FDAD / native direct` | `$1AD2`, `$1AEE` |
| `$FE7F / native direct` | `$0EF8`, `$0F4B` |
| `$FE80 / native direct` | `$0EF2`, `$0F46` |
| `$FE81 / native direct` | `$0F30`, `$0F50` |
| `$FE82 / native direct` | `$0E56`, `$0E69`, `$0E7C`, `$0E94`, `$0EA7`, `$0F3A`, `$0F56`, `$118F` |
| `$FE83 / native direct` | `$0D5F` |
| `$FE85 / native direct` | `$0D51` |
| `$FE8B / native direct` | `$14F1` |
| `$FE8D / native direct` | `$14F5`, `$1563` |
| `$FE91 / native direct` | `$14E3`, `$14EE` |
| `$FE92 / native direct` | `$12FB`, `$1306` |
| `$FE94 / native direct` | `$134F`, `$135A` |
| `$FE95 / native direct` | `$134C` |
| `$FE97 / native direct` | `$12EC`, `$12F6`, `$12FE`, `$13C7` |
| `$FE98 / native direct` | `$133E`, `$1348`, `$1352`, `$13C2` |
| `$FE9A / native direct` | `$156C` |
| `$FE9B / native direct` | `$13B8`, `$14DA` |
| `$FE9C / native direct` | `$1544` |
| `$FE9D / native direct` | `$138A` |
| `$FE9F / native direct` | `$1329` |
| `$FEA0 / native direct` | `$138F`, `$15B2`, `$1F28` |
| `$FEA3 / native direct` | `$12C6` |
| `$FEAA / native direct` | `$0C7B` |
| `$FEAB / native direct` | `$0C7F`, `$0C86` |
| `$FEAC / native direct` | `$0C5D`, `$0C8A`, `$12D4` |
| `$FEF4 / native direct` | `$07A5`, `$07DD`, `$0808`, `$081D` |
| `$FEF6 / native direct` | `$0794`, `$07D7`, `$0802`, `$0817` |
| `$FEF9 / native direct` | `$080B`, `$0820` |

### pps2

| RAM operand / form | Source cells |
| --- | --- |
| `$F6DC / TERSE memory operand` | `$3DF8`, `$3E6B` |
| `$F6DD / TERSE memory operand` | `$3D78`, `$3DDF` |
| `$F6DE / TERSE memory operand` | `$3D3D`, `$3E2D` |
| `$F6DF / TERSE memory operand` | `$3D06`, `$3DA1` |
| `$F6E0 / TERSE memory operand` | `$3D33`, `$3DEA`, `$3E0A`, `$3E19`, `$3E5D` |
| `$F6E2 / TERSE memory operand` | `$3CFC`, `$3D6A`, `$3D7E`, `$3D8D`, `$3DD1` |
| `$F6E4 / TERSE memory operand` | `$3D49`, `$3E33` |
| `$F6E5 / TERSE memory operand` | `$3D12`, `$3DA7` |
| `$F6EA / TERSE memory operand` | `$33CF`, `$33D5`, `$3411`, `$3417` |
| `$F727 / TERSE memory operand` | `$2CD7` |
| `$FD3F / native direct` | `$2C3D` |
| `$FD50 / native direct` | `$2C36` |
| `$FD6F / native direct` | `$2C2A` |
| `$FD80 / native direct` | `$2C23` |
| `$FD83 / TERSE memory operand` | `$36CB` |
| `$FD84 / native direct` | `$2266`, `$2288` |
| `$FD85 / native direct` | `$21C7`, `$2269` |
| `$FD87 / TERSE memory operand` | `$34EF` |
| `$FD88 / TERSE memory operand` | `$34F5` |
| `$FDA9 / native direct` | `$204C` |
| `$FDA9 / TERSE memory operand` | `$26F4`, `$2C8D` |
| `$FDAA / native direct` | `$202C` |
| `$FDAF / TERSE memory operand` | `$2D76`, `$2D86` |
| `$FE83 / TERSE memory operand` | `$264E` |
| `$FE86 / TERSE memory operand` | `$2706` |
| `$FE8D / native direct` | `$263F` |
| `$FE91 / TERSE memory operand` | `$26CA`, `$278C` |
| `$FE92 / TERSE memory operand` | `$26C4` |
| `$FE93 / TERSE memory operand` | `$26AF` |
| `$FE95 / TERSE memory operand` | `$2696` |
| `$FE96 / TERSE memory operand` | `$2676` |
| `$FE97 / TERSE memory operand` | `$2670` |
| `$FE98 / TERSE memory operand` | `$2690` |
| `$FE99 / TERSE memory operand` | `$26B8` |
| `$FE9A / TERSE memory operand` | `$2718` |
| `$FE9B / TERSE memory operand` | `$271E` |
| `$FE9C / TERSE memory operand` | `$26FA` |
| `$FE9D / TERSE memory operand` | `$2712` |
| `$FE9E / TERSE memory operand` | `$270C` |
| `$FE9F / TERSE memory operand` | `$2700` |
| `$FEA0 / TERSE memory operand` | `$26BE` |
| `$FEA1 / TERSE memory operand` | `$266A` |
| `$FEA2 / TERSE memory operand` | `$26A9` |
| `$FEA3 / TERSE memory operand` | `$268A` |
| `$FEA4 / TERSE memory operand` | `$2660` |
| `$FEA6 / TERSE memory operand` | `$26A0` |
| `$FEA8 / TERSE memory operand` | `$2680` |

### pps3

| RAM operand / form | Source cells |
| --- | --- |
| `$F5F0 / TERSE memory operand` | `$89A1`, `$8B1C` |
| `$F5F1 / TERSE memory operand` | `$8905`, `$8926`, `$8932`, `$893E`, `$8964` |
| `$F5F2 / TERSE memory operand` | `$88A0`, `$88B4`, `$88C0`, `$88CC`, `$88F2` |
| `$F5F3 / TERSE memory operand` | `$872B`, `$874C`, `$8758`, `$8764`, `$878A` |
| `$F5F4 / TERSE memory operand` | `$8790` |
| `$F5F5 / TERSE memory operand` | `$86C6`, `$86DA`, `$86E6`, `$86F2`, `$8718` |
| `$F5F6 / TERSE memory operand` | `$85CA` |
| `$F5F7 / TERSE memory operand` | `$85D0`, `$8652` |
| `$F5F8 / TERSE memory operand` | `$85D9`, `$85E2`, `$85ED`, `$85F8`, `$860B`, `$8616` |
| `$F5F9 / TERSE memory operand` | `$852B` |
| `$F5FA / TERSE memory operand` | `$8531`, `$85A6` |
| `$F5FB / TERSE memory operand` | `$853A`, `$8543`, `$854E`, `$8559`, `$856C`, `$8577` |
| `$F5FC / TERSE memory operand` | `$84B1`, `$84D2`, `$84E0`, `$8506` |
| `$F5FE / TERSE memory operand` | `$8444`, `$845E`, `$846C`, `$8492` |
| `$F5FF / TERSE memory operand` | `$8458`, `$8498`, `$850C` |
| `$F6E6 / TERSE memory operand` | `$939D`, `$93D4`, `$93ED`, `$942F`, `$9473` |
| `$F6E7 / TERSE memory operand` | `$9499` |
| `$F71E / TERSE memory operand` | `$920C` |
| `$F71F / TERSE memory operand` | `$9255` |
| `$F720 / TERSE memory operand` | `$9287`, `$92BF` |
| `$F724 / TERSE memory operand` | `$91B6`, `$91FB`, `$9493` |
| `$F725 / TERSE memory operand` | `$93F3`, `$9435`, `$9479` |
| `$F727 / TERSE memory operand` | `$9429`, `$946A` |
| `$FDAF / TERSE memory operand` | `$8CEC`, `$8CFD` |

### pps4

| RAM operand / form | Source cells |
| --- | --- |
| `$F6E6 / TERSE memory operand` | `$BDE7` |
| `$F6E7 / TERSE memory operand` | `$BDAE` |
| `$F6EA / TERSE memory operand` | `$BEF0`, `$BEF6` |
| `$FDAF / TERSE memory operand` | `$BF07` |
| `$FDB8 / TERSE memory operand` | `$BF01` |

### pps5

| RAM operand / form | Source cells |
| --- | --- |
| `$E1D4 / native direct` | `$4658`, `$51FD` |
| `$E1D4 / TERSE memory operand` | `$4402` |
| `$E1D5 / TERSE memory operand` | `$48A3` |
| `$E1D7 / TERSE memory operand` | `$485D` |
| `$E1D9 / native direct` | `$435C` |
| `$E1D9 / TERSE memory operand` | `$4462` |
| `$E1DA / TERSE memory operand` | `$48B6` |
| `$E1DB / TERSE memory operand` | `$4881` |
| `$FE98 / TERSE memory operand` | `$526F`, `$52A6` |
| `$FE9A / TERSE memory operand` | `$4A33`, `$4A3F`, `$4A69`, `$4AA0`, `$4ACD` |
| `$FE9B / TERSE memory operand` | `$4A10`, `$4A51`, `$4AAA`, `$4AE5` |
| `$FE9C / TERSE memory operand` | `$4A16`, `$4A59`, `$4AB8`, `$4AD7` |
| `$FE9D / TERSE memory operand` | `$45C1`, `$45DE` |
| `$FE9E / TERSE memory operand` | `$4394`, `$43A7` |
| `$FE9F / native direct` | `$4304`, `$4946` |
| `$FE9F / TERSE memory operand` | `$4425`, `$4444`, `$449D`, `$46AB`, `$46BD`, `$46E1`, `$4837`, `$4C41`, `$4DD4` |
| `$FEA1 / native direct` | `$4316`, `$4949`, `$4975`, `$4980` |
| `$FEA1 / TERSE memory operand` | `$440D`, `$4418`, `$448B`, `$4556`, `$4590`, `$46B1`, `$4857`, `$4A77`, `$4B24`, `$4B38`, `$5217`, `$5269`, `$52C3` |
| `$FEA3 / native direct` | `$42BC`, `$4652`, `$4959` |
| `$FEA3 / TERSE memory operand` | `$438E`, `$439E`, `$43B1`, `$43F7` |
| `$FEA4 / native direct` | `$4199`, `$41E3` |
| `$FEA5 / native direct` | `$4193`, `$41DE` |
| `$FEA6 / native direct` | `$41C9`, `$41E8` |
| `$FEA7 / native direct` | `$410A`, `$411A`, `$412A`, `$413E`, `$414E`, `$41D3`, `$41EE` |
| `$FEA8 / native direct` | `$4322` |
| `$FEA8 / TERSE memory operand` | `$44F4` |
| `$FEA9 / TERSE memory operand` | `$4773`, `$477C`, `$479D` |
| `$FEAA / TERSE memory operand` | `$46CE`, `$47D6`, `$47E1`, `$48F6`, `$491E`, `$4937` |
| `$FEAC / TERSE memory operand` | `$4795`, `$47BD`, `$481E`, `$48FC` |
| `$FEB9 / TERSE memory operand` | `$582C`, `$590F`, `$5936` |
| `$FECE / TERSE memory operand` | `$5351`, `$5365`, `$5579`, `$55C4`, `$55EF`, `$560C`, `$563A`, `$5653`, `$574F`, `$57A2`, `$57B0` |
| `$FECF / TERSE memory operand` | `$5260`, `$52D3`, `$5477`, `$557F`, `$5662`, `$57D3`, `$57ED`, `$57F5` |
| `$FED0 / TERSE memory operand` | `$521F`, `$524A`, `$525A`, `$5471`, `$5588`, `$565C` |
| `$FED1 / TERSE memory operand` | `$4FA3`, `$5053`, `$5062` |
| `$FEE2 / native direct` | `$4D2A` |
| `$FEE2 / TERSE memory operand` | `$4E5B` |
| `$FEE3 / native direct` | `$4CD4` |
| `$FEE3 / TERSE memory operand` | `$4E55` |

### pps6

| RAM operand / form | Source cells |
| --- | --- |
| `$E1D9 / TERSE memory operand` | `$6DDE` |
| `$E1EE / TERSE memory operand` | `$676E`, `$6811` |
| `$E1EF / TERSE memory operand` | `$6AAF` |
| `$E1F1 / TERSE memory operand` | `$6757`, `$683D` |
| `$E1F2 / TERSE memory operand` | `$6740`, `$6831` |
| `$E1F3 / TERSE memory operand` | `$6729`, `$6825` |
| `$E1F8 / TERSE memory operand` | `$67B0`, `$67F7` |
| `$E1F9 / TERSE memory operand` | `$6785`, `$67DD` |
| `$E1FA / TERSE memory operand` | `$67B6`, `$6805` |
| `$E1FB / TERSE memory operand` | `$678B`, `$67EB` |
| `$FE9F / TERSE memory operand` | `$692F`, `$6998`, `$69A2`, `$69C0` |
| `$FEA1 / TERSE memory operand` | `$64AF` |
| `$FEA8 / TERSE memory operand` | `$68A5` |
| `$FEA9 / TERSE memory operand` | `$6850`, `$6878`, `$6899`, `$68F1`, `$6916` |
| `$FEAA / TERSE memory operand` | `$68C3`, `$6B87`, `$6E05` |
| `$FEAB / TERSE memory operand` | `$6908`, `$6986`, `$69B0` |
| `$FEAC / TERSE memory operand` | `$68E7`, `$6910`, `$6969`, `$6A5E`, `$6AFA`, `$6B29`, `$6B64`, `$6BDB`, `$6C3F`, `$6C6A`, `$6C95`, `$6CC4`, `$6CF3`, `$6D20`, `$6D73`, `$6DB3` |

### pps8

| RAM operand / form | Source cells |
| --- | --- |
| `$E1E6 / TERSE memory operand` | `$BEBC` |
| `$E1EB / TERSE memory operand` | `$BCEC` |
| `$E1EF / TERSE memory operand` | `$BD4A`, `$BF04` |
| `$E1FC / TERSE memory operand` | `$BE73`, `$BE81` |
| `$E1FD / TERSE memory operand` | `$BE87`, `$BEC2` |
| `$E1FF / TERSE memory operand` | `$B062`, `$B77C`, `$B91C`, `$BEFE` |
| `$F727 / TERSE memory operand` | `$B0E4`, `$B0EC` |
| `$F754 / TERSE memory operand` | `$B942` |
| `$F756 / TERSE memory operand` | `$BDA0` |
| `$FD83 / TERSE memory operand` | `$BD50`, `$BF0A` |
| `$FE7C / TERSE memory operand` | `$BEE8` |

### pps9

| RAM operand / form | Source cells |
| --- | --- |
| `$E140 / TERSE memory operand` | `$D083` |
| `$E141 / TERSE memory operand` | `$D07D` |
| `$E143 / TERSE memory operand` | `$C352`, `$D08F` |
| `$E145 / TERSE memory operand` | `$C335`, `$D089` |
| `$E148 / TERSE memory operand` | `$CD49`, `$D069` |
| `$E1DD / TERSE memory operand` | `$C2EF`, `$C33D`, `$C4E8`, `$C575`, `$C6C4`, `$CE05`, `$D0B3`, `$D5A0`, `$D620` |
| `$E1EE / TERSE memory operand` | `$D075` |
| `$E1EF / TERSE memory operand` | `$D359` |
| `$E1F1 / TERSE memory operand` | `$CDCF` |
| `$E1F2 / TERSE memory operand` | `$D057` |
| `$E1F3 / TERSE memory operand` | `$D2BF`, `$D2F4` |
| `$E1FD / TERSE memory operand` | `$D5F4` |
| `$E1FF / TERSE memory operand` | `$C535`, `$D5BE`, `$DB5B`, `$DB67`, `$DBD5`, `$DCDA`, `$DE93` |
| `$F5ED / TERSE memory operand` | `$C7DF`, `$C7E9`, `$C7FD`, `$C878` |
| `$F5EE / TERSE memory operand` | `$C8B9`, `$C8D0`, `$C8DC`, `$CAA1` |
| `$F5EF / TERSE memory operand` | `$C48C`, `$C8EC`, `$D5EE` |
| `$F5F4 / TERSE memory operand` | `$CB1F` |
| `$F5FF / TERSE memory operand` | `$CD67`, `$D219` |
| `$F6C1 / TERSE memory operand` | `$D890` |
| `$F6C2 / TERSE memory operand` | `$D85C` |
| `$F6C4 / TERSE memory operand` | `$DD48`, `$DD6A` |
| `$F6C6 / TERSE memory operand` | `$DD4E`, `$DD70` |
| `$F6C8 / TERSE memory operand` | `$DB32` |
| `$F6CA / TERSE memory operand` | `$D6E0`, `$D6EA`, `$DD15`, `$DE0C`, `$DE65` |
| `$F6CB / TERSE memory operand` | `$D6F9`, `$D71B`, `$D765`, `$D7DB`, `$DC72`, `$DD7C`, `$DDF7`, `$DE12`, `$DE7A` |
| `$F6D5 / TERSE memory operand` | `$D7F8`, `$DB2C`, `$DBA9` |
| `$F6D6 / TERSE memory operand` | `$D7EE`, `$DADB`, `$DB26`, `$DB91` |
| `$F6D7 / TERSE memory operand` | `$DAA7`, `$DAE1`, `$DB8B`, `$DBA3`, `$DD0C`, `$DE89` |
| `$F6D8 / TERSE memory operand` | `$D6D1`, `$D710` |
| `$F6DA / TERSE memory operand` | `$D7C6`, `$DBC6`, `$DC33`, `$DCC1`, `$DD57`, `$DDA4`, `$DDB1`, `$DDCD`, `$DDDB`, `$DE28` |
| `$F6DD / TERSE memory operand` | `$C9E1`, `$D3E5` |
| `$F6E7 / TERSE memory operand` | `$D270` |
| `$F6E8 / TERSE memory operand` | `$D26A` |
| `$F71E / TERSE memory operand` | `$D23E` |
| `$F722 / TERSE memory operand` | `$D5CA` |
| `$F723 / TERSE memory operand` | `$D5C4` |
| `$F725 / TERSE memory operand` | `$CD51` |
| `$F727 / TERSE memory operand` | `$C592`, `$C59A` |
| `$F72A / TERSE memory operand` | `$CD23`, `$CD8E` |
| `$F754 / TERSE memory operand` | `$D4E6` |
| `$FD83 / TERSE memory operand` | `$D09B`, `$D35F` |
| `$FDA9 / TERSE memory operand` | `$C600`, `$DBC0`, `$DC92`, `$DC9D` |
| `$FDAF / TERSE memory operand` | `$D3D8` |
| `$FEF8 / TERSE memory operand` | `$D051` |
| `$FEF9 / TERSE memory operand` | `$D04B` |

## Immediate I/O Operands

5 numeric immediate port operands. Confirm their board-level role against the hardware documentation during WP3.

| ROM | Port operation | Source cells |
| --- | --- | --- |
| pps1 | `OUT $F8` | `$0033` |
| pps1 | `OUT $F9` | `$0037` |
| pps1 | `OUT $FA` | `$003B` |
| pps1 | `OUT $FB` | `$003F` |
| pps1 | `OUT $FF` | `$0043` |

The physical byte inventory is recorded in [ROM Range Inventory](../rom-range-inventory.md).

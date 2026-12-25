{ ... }:

{
  # Used in hyprland.lua with: kb_layout = "enghun"
  xdg.configFile."xkb/symbols/enghun".text = ''
    // EngHun: US layout with Hungarian letters on Option/Alt
    // Converted from keyboard-layout.keylayout
    default partial alphanumeric_keys
    xkb_symbols "basic" {
      name[Group1]="English (US, Hungarian letters on Alt)";

      key <TLDE> { type[Group1]="FOUR_LEVEL", [ U0060         , U007E         , dead_grave    , U0060 ] }; // ` ~ dead_grave `
      key <AE01> { type[Group1]="FOUR_LEVEL", [ 1             , U0021         , U00A1         , U2044 ] }; // 1 ! ¡ ⁄
      key <AE02> { type[Group1]="FOUR_LEVEL", [ 2             , U0040         , U2122         , U20AC ] }; // 2 @ ™ €
      key <AE03> { type[Group1]="FOUR_LEVEL", [ 3             , U0023         , U00A3         , U2039 ] }; // 3 # £ ‹
      key <AE04> { type[Group1]="FOUR_LEVEL", [ 4             , U0024         , U00A2         , U203A ] }; // 4 $ ¢ ›
      key <AE05> { type[Group1]="FOUR_LEVEL", [ 5             , U0025         , U221E         , UFB01 ] }; // 5 % ∞ ﬁ
      key <AE06> { type[Group1]="FOUR_LEVEL", [ 6             , U005E         , U00A7         , UFB02 ] }; // 6 ^ § ﬂ
      key <AE07> { type[Group1]="FOUR_LEVEL", [ 7             , U0026         , U00B6         , U2021 ] }; // 7 & ¶ ‡
      key <AE08> { type[Group1]="FOUR_LEVEL", [ 8             , U002A         , U2022         , U00B0 ] }; // 8 * • °
      key <AE09> { type[Group1]="FOUR_LEVEL", [ 9             , U0028         , U00AA         , U00B7 ] }; // 9 ( ª ·
      key <AE10> { type[Group1]="FOUR_LEVEL", [ 0             , U0029         , U00F6         , U00D6 ] }; // 0 ) ö Ö
      key <AE11> { type[Group1]="FOUR_LEVEL", [ U002D         , U005F         , U00FC         , U00DC ] }; // - _ ü Ü
      key <AE12> { type[Group1]="FOUR_LEVEL", [ U003D         , U002B         , U00F3         , U00D3 ] }; // = + ó Ó
      key <AD01> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ q             , Q             , U0153         , U0152 ] }; // q Q œ Œ
      key <AD02> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ w             , W             , U2211         , U201E ] }; // w W ∑ „
      key <AD03> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ e             , E             , dead_acute    , U00B4 ] }; // e E dead_acute ´
      key <AD04> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ r             , R             , U00AE         , U2030 ] }; // r R ® ‰
      key <AD05> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ t             , T             , U2020         , U02C7 ] }; // t T † ˇ
      key <AD06> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ y             , Y             , U00A5         , U00C1 ] }; // y Y ¥ Á
      key <AD07> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ u             , U             , dead_diaeresis, U00A8 ] }; // u U dead_diaeresis ¨
      key <AD08> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ i             , I             , U00ED         , U00CD ] }; // i I í Í
      key <AD09> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ o             , O             , U00F8         , U00D8 ] }; // o O ø Ø
      key <AD10> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ p             , P             , U03C0         , U220F ] }; // p P π ∏
      key <AD11> { type[Group1]="FOUR_LEVEL", [ U005B         , U007B         , U0151         , U0150 ] }; // [ { ő Ő
      key <AD12> { type[Group1]="FOUR_LEVEL", [ U005D         , U007D         , U00FA         , U00DA ] }; // ] } ú Ú
      key <AC01> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ a             , A             , U00E5         , U00C5 ] }; // a A å Å
      key <AC02> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ s             , S             , U00DF         , U00CD ] }; // s S ß Í
      key <AC03> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ d             , D             , U2202         , U00CE ] }; // d D ∂ Î
      key <AC04> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ f             , F             , U0192         , U00CF ] }; // f F ƒ Ï
      key <AC05> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ g             , G             , U00A9         , U02DD ] }; // g G © ˝
      key <AC06> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ h             , H             , U02D9         , U00D3 ] }; // h H ˙ Ó
      key <AC07> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ j             , J             , U2206         , U00D4 ] }; // j J ∆ Ô
      key <AC08> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ k             , K             , U02DA         , UF8FF ] }; // k K ˚ (apple)
      key <AC09> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ l             , L             , U00AC         , U00D2 ] }; // l L ¬ Ò
      key <AC10> { type[Group1]="FOUR_LEVEL", [ U003B         , U003A         , U00E9         , U00C9 ] }; // ; : é É
      key <AC11> { type[Group1]="FOUR_LEVEL", [ U0027         , U0022         , U00E1         , U00C1 ] }; // ' " á Á
      key <BKSL> { type[Group1]="FOUR_LEVEL", [ U005C         , U007C         , U0171         , U0170 ] }; // \ | ű Ű
      key <LSGT> { type[Group1]="FOUR_LEVEL", [ U00A7         , U00B1         , U00ED         , U00CD ] }; // § ± í Í
      key <AB01> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ z             , Z             , U03A9         , U00B8 ] }; // z Z Ω ¸
      key <AB02> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ x             , X             , U2248         , U02DB ] }; // x X ≈ ˛
      key <AB03> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ c             , C             , U00E7         , U00C7 ] }; // c C ç Ç
      key <AB04> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ v             , V             , U221A         , U25CA ] }; // v V √ ◊
      key <AB05> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ b             , B             , U222B         , U0131 ] }; // b B ∫ ı
      key <AB06> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ n             , N             , dead_tilde    , U02DC ] }; // n N dead_tilde ˜
      key <AB07> { type[Group1]="FOUR_LEVEL_SEMIALPHABETIC", [ m             , M             , U00B5         , U00C2 ] }; // m M µ Â
      key <AB08> { type[Group1]="FOUR_LEVEL", [ U002C         , U003C         , U2264         , U00AF ] }; // , < ≤ ¯
      key <AB09> { type[Group1]="FOUR_LEVEL", [ U002E         , U003E         , U2265         , U02D8 ] }; // . > ≥ ˘
      key <AB10> { type[Group1]="FOUR_LEVEL", [ U002F         , U003F         , U00F7         , U00BF ] }; // / ? ÷ ¿
      key <SPCE> { type[Group1]="FOUR_LEVEL", [ U0020         , U0020         , U00A0         , U00A0 ] }; // space space nbsp nbsp
    };
  '';
}

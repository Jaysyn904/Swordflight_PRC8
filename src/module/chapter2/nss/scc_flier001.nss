//Check if PC has wings or is polymorphed into a form capable of flight.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 int nForm = GetAppearanceType(oPC);
 int nWings = GetCreatureWingType(oPC);

    if((nWings > 0 && nWings < 79) || nWings == 90)//CEP and Project Q wing models
        return TRUE;

    if (nForm== APPEARANCE_TYPE_PARROT  ||
        nForm== APPEARANCE_TYPE_BAT ||
        nForm== APPEARANCE_TYPE_BAT_HORROR  ||
        nForm== APPEARANCE_TYPE_DRAGON_BLACK    ||
        nForm== APPEARANCE_TYPE_DRAGON_BLUE ||
        nForm== APPEARANCE_TYPE_DRAGON_BRASS    ||
        nForm== APPEARANCE_TYPE_DRAGON_BRONZE   ||
        nForm== APPEARANCE_TYPE_DRAGON_COPPER   ||
        nForm== APPEARANCE_TYPE_DRAGON_GOLD ||
        nForm== APPEARANCE_TYPE_DRAGON_GREEN    ||
        nForm== APPEARANCE_TYPE_DRAGON_PRIS ||
        nForm== APPEARANCE_TYPE_DRAGON_RED  ||
        nForm== APPEARANCE_TYPE_DRAGON_SHADOW   ||
        nForm== APPEARANCE_TYPE_DRAGON_SILVER   ||
        nForm== APPEARANCE_TYPE_DRAGON_WHITE    ||
        nForm== APPEARANCE_TYPE_ELEMENTAL_AIR   ||
        nForm== APPEARANCE_TYPE_ELEMENTAL_AIR_ELDER ||
        nForm== APPEARANCE_TYPE_FAIRY   ||
        nForm== APPEARANCE_TYPE_GARGOYLE    ||
        nForm== APPEARANCE_TYPE_HELMED_HORROR   ||
        nForm== APPEARANCE_TYPE_LANTERN_ARCHON  ||
        nForm== APPEARANCE_TYPE_QUASIT  ||
        nForm== APPEARANCE_TYPE_IMP ||
        nForm== APPEARANCE_TYPE_MEPHIT_AIR  ||
        nForm== APPEARANCE_TYPE_MEPHIT_DUST ||
        nForm== APPEARANCE_TYPE_MEPHIT_EARTH    ||
        nForm== APPEARANCE_TYPE_MEPHIT_FIRE ||
        nForm== APPEARANCE_TYPE_MEPHIT_ICE  ||
        nForm== APPEARANCE_TYPE_MEPHIT_MAGMA    ||
        nForm== APPEARANCE_TYPE_MEPHIT_OOZE ||
        nForm== APPEARANCE_TYPE_MEPHIT_SALT ||
        nForm== APPEARANCE_TYPE_MEPHIT_STEAM    ||
        nForm== APPEARANCE_TYPE_MEPHIT_WATER    ||
        nForm== APPEARANCE_TYPE_WILL_O_WISP ||
        nForm== APPEARANCE_TYPE_FALCON  ||
        nForm== APPEARANCE_TYPE_RAVEN   ||
        nForm== APPEARANCE_TYPE_SHADOW  ||
        nForm== APPEARANCE_TYPE_SHADOW_FIEND    ||
        nForm== APPEARANCE_TYPE_SPECTRE ||
        nForm== APPEARANCE_TYPE_SUCCUBUS    ||
        nForm== APPEARANCE_TYPE_ALLIP   ||
        nForm== APPEARANCE_TYPE_WRAITH  ||
        nForm== APPEARANCE_TYPE_SEAGULL_FLYING  ||
        nForm== APPEARANCE_TYPE_SPHINX  ||
        nForm== APPEARANCE_TYPE_GYNOSPHINX  ||
        nForm== APPEARANCE_TYPE_MANTICORE   ||
        nForm== APPEARANCE_TYPE_COCKATRICE  ||
        nForm== APPEARANCE_TYPE_FAERIE_DRAGON   ||
        nForm== APPEARANCE_TYPE_PSEUDODRAGON    ||
        nForm== APPEARANCE_TYPE_WYRMLING_BLACK  ||
        nForm== APPEARANCE_TYPE_WYRMLING_BLUE   ||
        nForm== APPEARANCE_TYPE_WYRMLING_BRASS  ||
        nForm== APPEARANCE_TYPE_WYRMLING_BRONZE ||
        nForm== APPEARANCE_TYPE_WYRMLING_COPPER ||
        nForm== APPEARANCE_TYPE_WYRMLING_GOLD   ||
        nForm== APPEARANCE_TYPE_WYRMLING_GREEN  ||
        nForm== APPEARANCE_TYPE_WYRMLING_RED    ||
        nForm== APPEARANCE_TYPE_WYRMLING_SILVER ||
        nForm== APPEARANCE_TYPE_WYRMLING_WHITE  ||
        nForm== APPEARANCE_TYPE_DEVIL   ||
        nForm== APPEARANCE_TYPE_BEHOLDER    ||
        nForm== APPEARANCE_TYPE_BEHOLDER_MAGE   ||
        nForm== APPEARANCE_TYPE_BEHOLDER_EYEBALL    ||
        nForm== APPEARANCE_TYPE_DRACOLICH   ||
        nForm== APPEARANCE_TYPE_HARPY   ||
        nForm== APPEARANCE_TYPE_DEMI_LICH   ||
        nForm== 455 || // Wyvern Adult
        nForm== 456 || // Wyvern Great
        nForm== 457 || // Wyvern Juvenile
        nForm== 458 || // Wyvern Young
        nForm== APPEARANCE_TYPE_BEHOLDER_MOTHER )
  return TRUE;

 return FALSE;
}

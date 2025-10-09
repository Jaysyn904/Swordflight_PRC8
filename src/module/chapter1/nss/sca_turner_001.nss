void main()
{
 object oPC=GetPCSpeaker();


 if (GetLevelByClass(CLASS_TYPE_CLERIC, oPC) >= 1)
   {
    SetCustomToken (107, "cleric");
   }

 else if (GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC) >= 1
          && GetAlignmentGoodEvil(oPC)==ALIGNMENT_EVIL)
   {
    SetCustomToken (107, "blackguard");
   }

 else if (GetLevelByClass(CLASS_TYPE_PALADIN, oPC) >= 1
          && GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
   {
    SetCustomToken (107, "paladin");
   }

 else if (GetLevelByClass(CLASS_TYPE_RANGER, oPC) >= 4)
   {
    SetCustomToken (107, "ranger");
   }

 else
   {
    SetCustomToken (107, "servant");
   }

}

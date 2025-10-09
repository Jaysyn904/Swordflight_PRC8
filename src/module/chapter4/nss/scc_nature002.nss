 //Check if PC is a Ranger or Druid.
//Also includes random factor.

 #include "prc_class_const"
 
int StartingConditional()
{
 int nRnd=d4();
 object oPC=GetPCSpeaker();

 if (nRnd > 1)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_DRUID,oPC)+GetLevelByClass(CLASS_TYPE_RANGER,oPC)+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC)+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC) >= 1)
  return TRUE;

 return FALSE;
}


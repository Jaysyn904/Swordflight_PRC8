//Check if PC has a familiar present and if familiar is capable of flight
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 int nType=GetFamiliarCreatureType(oPC);
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sTag);

 if (!GetIsObjectValid(oItem))
  return FALSE;

 if (!GetIsObjectValid(oFamiliar))
  return FALSE;

 if (nType==FAMILIAR_CREATURE_TYPE_BAT)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_EYEBALL)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_FAIRY_DRAGON)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_FIREMEPHIT)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_ICEMEPHIT)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_IMP)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_PIXIE)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_PSEUDO_DRAGON)
  return TRUE;

 if (nType==FAMILIAR_CREATURE_TYPE_RAVEN)
  return TRUE;

 return FALSE;
}

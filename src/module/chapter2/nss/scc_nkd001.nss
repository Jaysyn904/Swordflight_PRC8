//Check if PC is wearing clothes, with random factor
int StartingConditional()
{
 int nRnd=d2();
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_CHEST,oPC);
 effect ePC=GetFirstEffect(oPC);
 int nCheck=0;

 while (GetIsEffectValid(ePC) && nCheck==0)
  {
   if (GetEffectType(ePC)==EFFECT_TYPE_POLYMORPH)
    nCheck=1;

   ePC=GetNextEffect(oPC);
  }

 if (nCheck==1)
  return FALSE;

 if (nRnd > 1)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return FALSE;

 return TRUE;
}

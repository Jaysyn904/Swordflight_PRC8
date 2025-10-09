void main()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 object oPC=GetLastDisturbed();
 object oPort=GetNearestObjectByTag("pl_lichport001");
 object oDoor=GetNearestObjectByTag("dr_lichlair006");
 int nReady=GetLocalInt(oPort,"PCTALK");
 int nCount=GetLocalInt(oPort,"PRTLCOUNT")+1;
 int nID=StringToInt(sID);
 effect eDest=EffectVisualEffect(VFX_FNF_GREATER_RUIN);
 effect eZap=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_EVIL);
 effect eHit=EffectVisualEffect(VFX_IMP_DESTRUCTION);
 location lSelf=GetLocation(OBJECT_SELF);
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nXP=GetJournalQuestExperience("j_pirate");
 int nStack=GetItemStackSize(oItem);

 if (nReady < 2)
  return;

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED)
  return;

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 if (sTag=="NW_IT_MPOTION001" || sTag=="NW_IT_MPOTION020" || sTag=="NW_IT_MPOTION002"
      || sTag=="NW_IT_MPOTION003" || sTag=="NW_IT_MPOTION012" || sTag=="curesevpot001"
      || sTag=="curesevpot001")
  {
   if (nCount==nID)
    {
     if (nID==5)
      {
       if (GetLocalInt(GetModule(),"MAZARA")==1)
        SetLocalInt(oDoor,"PCTALK",1);

       else
        SetLocked(oDoor,FALSE);

       if (nStack > 1)
        SetItemStackSize(oItem,nStack-1);

       else
        DestroyObject(oItem);

       SetLocalInt(oPort,"PCTALK",3);
       SpeakString("The portal closes!");
       GiveXPToCreature(oPC,nXP/2);
       AddJournalQuestEntry("j_pirate",8,oPC);
       SetLocalFloat(GetModule(),"MAINQUEST",0.5);
       DestroyObject(oPort,1.5);
       DestroyObject(GetObjectByTag("pl_lichport002"),1.5);
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDest,lSelf);
       DestroyObject(OBJECT_SELF,2.0);
      }

     else
      {
       if (nStack > 1)
        SetItemStackSize(oItem,nStack-1);

       else
        DestroyObject(oItem);

       SetLocalInt(oPort,"PRTLCOUNT",nCount);
       SpeakString("The pedestal vanishes as the magical energies it sustains are disrupted.");
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDest,lSelf);
       DestroyObject(OBJECT_SELF,2.0);
      }
    }

   else
    {
     DestroyObject(oItem);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(16+d8(4),DAMAGE_TYPE_NEGATIVE),oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(16+d8(4),DAMAGE_TYPE_MAGICAL),oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eZap,lSelf);
     SpeakString("You have attempted to disrupt the magic sustaining the portal in an incorrect order, causing a damaging blast of energies to be released.");
    }
  }

 else
  SpeakString("Only healing potions will produce any effect.");
}

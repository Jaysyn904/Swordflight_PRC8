void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nAsc=GetAssociateType(oPC);
 object oItem;
 int nGood;
 int nLaw;

 //effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_CELESTIAL);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 oItem=GetInventoryDisturbItem();
 nGood=GetAlignmentGoodEvil(oPC);
 nLaw=GetAlignmentLawChaos(oPC);

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && GetLocalInt(oItem,"NEW")==FALSE)
  {
   if (nGood==ALIGNMENT_GOOD || nLaw==ALIGNMENT_LAWFUL)
    {
     AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
     FloatingTextStringOnCreature("You have stolen back some ill-gotten gains", oPC);
    }
  }

 else if (nType==INVENTORY_DISTURB_TYPE_ADDED)
  {
   SetLocalInt(oItem,"NEW",TRUE);
  }
}

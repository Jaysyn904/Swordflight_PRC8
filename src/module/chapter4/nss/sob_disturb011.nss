void main()
{
 object oPC=GetLastDisturbed();
 int nAsc=GetAssociateType(oPC);
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nCount=GetLocalInt(OBJECT_SELF,"TAKECOUNT")+1;
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);


 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 int nAlign=GetAlignmentGoodEvil(oPC);
 int nGood=GetGoodEvilValue(oPC);
 int nEvil=100-nGood;
 int nXP=3000+(nEvil*5);
 effect eHit=EffectDamage(nGood,DAMAGE_TYPE_MAGICAL);

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED)
  {
   if (nCount < 6)
    {
     SendMessageToPC(oPC,"You have retrieved an item guarded by potentially deadly Baatorian magic.");
     GiveXPToCreature(oPC,50);
     SetLocalInt(OBJECT_SELF,"TAKECOUNT",nCount);
    }

   if (sTag=="lolthorb001")
    {
     SpeakString("As you take this strange orb, it vanishes in a burst of magical energy.");

     if (nAlign==ALIGNMENT_EVIL)
      {
       SendMessageToPC(oPC,"You have absorbed magical energy from this orb, making you more powerful.");
       GiveXPToCreature(oPC,nXP);
      }

     else
      {
       SendMessageToPC(oPC,"The energy released from this orb hurts you.");
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
      }

     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
     DestroyObject(oItem);
    }
  }
}

void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nAsc=GetAssociateType(oPC);
 int nCount=GetLocalInt(OBJECT_SELF,"USECOUNT")+1;
 int nAlign=GetAlignmentGoodEvil(oPC);
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_IMP_HARM);
 effect eVisC=EffectVisualEffect(VFX_FNF_DISPEL);
 effect eHit=EffectDamage(d6(9)+36,DAMAGE_TYPE_DIVINE);
 effect eRegen=EffectRegenerate(3,6.0);
 effect eAB=EffectAttackIncrease(2);
 effect eDmg=EffectDamageIncrease(2,DAMAGE_TYPE_DIVINE);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED)
  return;

 if (nCount > 3)
  SpeakString("The object placed on the altar produces no effect. Perhpas it could only be used a limited number of times.");

 else if (sTag=="NW_IT_MSMLMISC17" || sTag=="demonheart002" || sTag=="devafeather001" || sTag=="beholdeye001" || sTag=="phylactshard001")
  {
   DestroyObject(oItem);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisC,OBJECT_SELF);
   SendMessageToPC(oPC,"This object vanishes in a burst of magical energy when placed on the altar.");
   SpeakString("You have earned the favor of Malar!");
   GiveXPToCreature(oPC,800+d8(8));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);

   if (nCount==1)
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRegen,oPC,2160.0);

   else if (nCount==2)
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAB,oPC,2160.0);

   else
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDmg,oPC,2160.0);


   if (nAlign==ALIGNMENT_GOOD)
     AdjustAlignment(oPC,ALIGNMENT_EVIL,d2()+3);

   else if (nAlign==ALIGNMENT_NEUTRAL)
     AdjustAlignment(oPC,ALIGNMENT_EVIL,d2()+2);

   else
     AdjustAlignment(oPC,ALIGNMENT_EVIL,d2());

   SendMessageToPC(oPC,"The favor of Malar, a dark power, has tainted you with evil.");

   SetLocalInt(OBJECT_SELF,"USECOUNT",nCount);
  }

 else
  {
   SpeakString("An unworthy offering!");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
  }
}

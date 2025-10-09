void PowerUp(object oPC)
 {
  effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
  effect eHP=ExtraordinaryEffect(EffectTemporaryHitpoints(150));
  effect eRegen=ExtraordinaryEffect(EffectRegenerate(1,6.0));
  int nXP=1100;
  int nLevel=GetHitDice(oPC);

  if (nLevel < 29)
   nXP=nXP*2;

  nXP=nXP+d100();

  ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHP,oPC,360.0);
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRegen,oPC,360.0);
  GiveXPToCreature(oPC,nXP);
 }

void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nAsc=GetAssociateType(oPC);
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 //int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist != INVENTORY_DISTURB_TYPE_ADDED)
  return;

 if (nID==1 && sTag=="xerxtoken001")
  {
   PowerUp(oPC);
   SpeakString("Some sort of power flows into you when you place the earring on the statue.");
   DestroyObject(oItem);
  }

 else if (nID==2 && sTag=="xerxtoken002")
  {
   PowerUp(oPC);
   SpeakString("Some sort of power flows into you when you place the necklace on the statue.");
   DestroyObject(oItem);
  }

 else if (nID==3 && sTag=="xerxtoken003")
  {
   PowerUp(oPC);
   SpeakString("Some sort of power flows into you when you place the bracelet on the statue.");
   DestroyObject(oItem);
  }

 else
  {
   SpeakString("This particular object has no special effect when placed on the statue.");
  }
}

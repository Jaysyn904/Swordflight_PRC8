void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 object oItem;
 location lSpwn=GetLocation(GetNearestObjectByTag("wp_archspwn001"));
 effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 //effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_CELESTIAL);

 if (nDone==TRUE)
  return;

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 oItem=GetInventoryDisturbItem();

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && GetLocalInt(oItem,"NEW")==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"archon001",lSpwn);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn);
   SetLocalInt(oArea,"ONCEDONE",TRUE);
  }

 else if (nType==INVENTORY_DISTURB_TYPE_ADDED)
  {
   SetLocalInt(oItem,"NEW",TRUE);
  }
}

void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nAsc=GetAssociateType(oPC);
 int nRgntA=GetLocalInt(OBJECT_SELF,"REAGENTA");
 int nRgntB=GetLocalInt(OBJECT_SELF,"REAGENTB");
 int nRgntC=GetLocalInt(OBJECT_SELF,"REAGENTC");
 int nRgntD=GetLocalInt(OBJECT_SELF,"REAGENTD");
 int nRgntE=GetLocalInt(OBJECT_SELF,"REAGENTE");
 int nRgntF=GetLocalInt(OBJECT_SELF,"REAGENTF");
 int nRgntG=GetLocalInt(OBJECT_SELF,"REAGENTG");
 int nRgntH=GetLocalInt(OBJECT_SELF,"REAGENTH");
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_S);
 effect eHit=EffectDamage(d6()+3,DAMAGE_TYPE_ELECTRICAL);
 effect eZap=EffectLinkEffects(eVis,eHit);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_ADDED)
  {
   if (sTag=="NW_IT_MSMLMISC08") //Fire Beetle Belly
    SetLocalInt(OBJECT_SELF,"REAGENTA",nRgntA+1);

   else if (sTag=="NW_IT_MSMLMISC19") //Fairy Dust
    SetLocalInt(OBJECT_SELF,"REAGENTB",nRgntB+1);

   else if (sTag=="NW_IT_MSMLMISC07") //Ettercap Gland
    SetLocalInt(OBJECT_SELF,"REAGENTC",nRgntC+1);

   else if (sTag=="nw_it_msmlmisc25") //Ichor
    SetLocalInt(OBJECT_SELF,"REAGENTD",nRgntD+1);

   else if (sTag=="NW_IT_MSMLMISC12") //Fenberry
    SetLocalInt(OBJECT_SELF,"REAGENTE",nRgntE+1);

   else if (sTag=="basiliskeye001") //Basilisk Eye
    SetLocalInt(OBJECT_SELF,"REAGENTF",nRgntF+1);

   else if (sTag=="NW_IT_MSMLMISC14") //Gargoyle Skull
    SetLocalInt(OBJECT_SELF,"REAGENTG",nRgntG+1);

   else if (sTag=="quartzblue001") //Blue Quartz Crystal
    SetLocalInt(OBJECT_SELF,"REAGENTH",nRgntH+1);

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);
     SpeakString("Placing this object into the device causes it to spark dangerously.");
    }
  }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED)
  {
   if (sTag=="NW_IT_MSMLMISC08") //Fire Beetle Belly
    SetLocalInt(OBJECT_SELF,"REAGENTA",nRgntA-1);

   else if (sTag=="NW_IT_MSMLMISC19") //Fairy Dust
    SetLocalInt(OBJECT_SELF,"REAGENTB",nRgntB-1);

   else if (sTag=="NW_IT_MSMLMISC07") //Ettercap Gland
    SetLocalInt(OBJECT_SELF,"REAGENTC",nRgntC-1);

   else if (sTag=="nw_it_msmlmisc25") //Ichor
    SetLocalInt(OBJECT_SELF,"REAGENTD",nRgntD-1);

   else if (sTag=="NW_IT_MSMLMISC12") //Fenberry
    SetLocalInt(OBJECT_SELF,"REAGENTE",nRgntE-1);

   else if (sTag=="basiliskeye001") //Basilisk Eye
    SetLocalInt(OBJECT_SELF,"REAGENTF",nRgntF-1);

   else if (sTag=="NW_IT_MSMLMISC14") //Gargoyle Skull
    SetLocalInt(OBJECT_SELF,"REAGENTG",nRgntG-1);

  else if (sTag=="quartzblue001") //Blue Quartz Crystal
    SetLocalInt(OBJECT_SELF,"REAGENTH",nRgntH-1);
  }
}

void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 object oAzph=GetNearestObjectByTag("aboleth001");
 object oEarth=GetItemPossessedBy(oAzph,"immgearearth001");
 object oAir=GetItemPossessedBy(oAzph,"immgearair002");
 object oFire=GetItemPossessedBy(oAzph,"immgearfire001");
 object oWater=GetItemPossessedBy(oAzph,"immgearwater001");
 object oMagic=GetItemPossessedBy(oAzph,"immgearmagic001");
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 int nID=StringToInt(sID);
 object oDoor=GetObjectByTag("dr_abolethx10"+sID);
 //int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nID==1)
  {
   DestroyObject(oEarth);
   SetLocalInt(oAzph,"PETRIMMUNE",0);
  }

 if (nID==2)
  {
   DestroyObject(oAir);
  }

 if (nID==3)
  {
   DestroyObject(oFire);
  }

 if (nID==4)
  {
   DestroyObject(oWater);
  }

 if (nID==5)
  {
   DestroyObject(oMagic);
  }

 DestroyObject(oDoor);
 GiveXPToCreature(oPC,50);
}

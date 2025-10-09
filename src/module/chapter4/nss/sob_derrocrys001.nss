void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 object oDerro=GetNearestObjectByTag("derro101");
 object oEarth=GetItemPossessedBy(oDerro,"immgearearth001");
 object oAir=GetItemPossessedBy(oDerro,"immgearair001");
 object oFire=GetItemPossessedBy(oDerro,"immgearfire001");
 object oWater=GetItemPossessedBy(oDerro,"immgearwater001");
 object oMagic=GetItemPossessedBy(oDerro,"immgearmagic001");
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 int nID=StringToInt(sID);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nID==1)
  {
   DestroyObject(oEarth);
   SetLocalInt(oDerro,"PETRIMMUNE",0);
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

 GiveXPToCreature(oPC,nXP);
}

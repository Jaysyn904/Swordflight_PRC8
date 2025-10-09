void main()
{
 object oPC=GetLastKiller();
 object oArea=GetArea(OBJECT_SELF);
 int nCount=GetLocalInt(oArea,"SDESTCOUNT")+1;

 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nCount==5)
  {
   SignalEvent(oArea,EventUserDefined(100));
  }

 GiveXPToCreature(oPC,10+d6());
 SetLocalInt(oArea,"SDESTCOUNT",nCount);
}

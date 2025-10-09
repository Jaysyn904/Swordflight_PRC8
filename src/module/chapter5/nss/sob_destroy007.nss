void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 object oArea=GetArea(OBJECT_SELF);
 int nLock=GetLocalInt(oArea,"TKDLOCK")+1;
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oPillar=GetObjectByTag("pl_drgslock"+sID);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nLock==4)
  SetPlotFlag(oPillar,FALSE);

 SendMessageToPC(oPC,"A magical object supporting your foes has been destroyed.");
 GiveXPToCreature(oPC,25);
 SetLocalInt(oArea,"TKDLOCK",nLock);
}

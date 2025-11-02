void main()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oHealer=GetObjectByTag("pl_heal"+sID);
 object oZapper=GetObjectByTag("pl_zaptrap"+sID);
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 SetPlotFlag(oHealer,FALSE);
 SetPlotFlag(oZapper,FALSE);
 SendMessageToPC(oPC,"A magical object supporting your foes has been destroyed.");
 GiveXPToCreature(oPC,50);
}

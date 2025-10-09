void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 object oCirc=GetNearestObjectByTag("pl_arccircle001");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 SetPlotFlag(oCirc,FALSE);
 DestroyObject(oCirc);
 SendMessageToPC(oPC,"A magical object supporting your foes has been destroyed.");
 GiveXPToCreature(oPC,50);
}

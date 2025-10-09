void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 object oMod=GetModule();
 int nLock=GetLocalInt(oMod,"TKDLOCK")+1;
 object oWard=GetObjectByTag("dr_dragons055");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nLock==3)
  {
   SendMessageToPC(oPC,"With all three magical 'locks' to Tarakondazum's prison destroyed, it should now be possible to enter it.");
   DestroyObject(oWard,0.1);
   SetLocalInt(oMod,"TKDLOCK",nLock);
  }

 else
  {
   SendMessageToPC(oPC,"One of the magical 'locks' to Tarakondazum's prison has been destroyed.");
   GiveXPToCreature(oPC,150);
   SetLocalInt(oMod,"TKDLOCK",nLock);
  }
}

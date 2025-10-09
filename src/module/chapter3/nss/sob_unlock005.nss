void main()
{
 string sLock=GetLocalString(OBJECT_SELF,"MYLOCK");
 object oLock=GetObjectByTag(sLock);
 object oPC=GetLastKiller();

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 GiveXPToCreature(oPC,15);
 SetLocked(oLock,FALSE);
}

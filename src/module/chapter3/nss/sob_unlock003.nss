void main()
{
 object oPC=GetLastUnlocked();
 int nDone=GetLocalInt(OBJECT_SELF,"OPENDONE");

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nLevel=GetHitDice(oPC);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,500/nLevel);
   SendMessageToPC(oPC,"You have made progress through the dungeon.");
   SetLocalInt(OBJECT_SELF,"OPENDONE",TRUE);
  }
}

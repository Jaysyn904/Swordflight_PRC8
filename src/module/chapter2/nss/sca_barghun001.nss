void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"DONEA");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,75);
   SendMessageToPC(oPC,"You have inspired Barazh to give more thought to his avaricious philosophy.");
   SetLocalInt(OBJECT_SELF,"DONEA",TRUE);
  }
}

void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nCheck=GetLocalInt(OBJECT_SELF,"DONEA");

 if (nCheck==FALSE)
  {
   SendMessageToPC(oPC,"You have found some information.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"DONEA",TRUE);
  }
}

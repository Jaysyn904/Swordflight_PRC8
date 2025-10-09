void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"QRZTCONVA");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SendMessageToPC(oPC,"You learn something about the wererats.");
   SetLocalInt(OBJECT_SELF,"QRZTCONVA",TRUE);
  }
}

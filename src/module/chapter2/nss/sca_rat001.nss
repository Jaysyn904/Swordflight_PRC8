void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(GetModule(),"RATCONVA");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SendMessageToPC(oPC,"You learn something about the wererats.");
   SetLocalInt(GetModule(),"RATCONVA",TRUE);
  }
}

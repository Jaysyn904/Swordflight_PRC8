void main()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(GetModule(),"SWRTREASUREAREA");

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SendMessageToPC(oPC,"You have learned the location of hidden treasure in the sewers.");
   SetLocalInt(GetModule(),"SWRTREASUREAREA",TRUE);
  }

 else
  {
   SendMessageToPC(oPC,"You have heard more of hidden treasure in the sewers, but it does not add much to what you already know.");
  }
}

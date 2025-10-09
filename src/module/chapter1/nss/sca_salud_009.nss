void main()
{
 object oPC=GetPCSpeaker();
 int nDmgcost=GetLocalInt(GetModule(),"SSVANDAL")*15;

 if (GetGold(GetPCSpeaker()) >= nDmgcost)
  {
   TakeGoldFromCreature(nDmgcost,oPC,TRUE);
   GiveXPToCreature(oPC,10);
   AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
   SetLocalInt(GetModule(),"SSVANDAL",0);
   RemoveJournalQuestEntry("j_restitution",oPC);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("So where is this restitution you promise? You don't actually have that much gold. What game are you playing?");
  }
}

void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 int nTalk=GetLocalInt(OBJECT_SELF,"TALKCOUNT");
 object oItem=GetItemPossessedBy(oPC,sItem);

 if (oItem==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You said you had it. Where is it?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,nGold);
   SetLocalInt(OBJECT_SELF,"PCTALK",nTalk);
  }
}

void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=GetJournalQuestExperience("j_rsinn");
 object oItem=GetItemPossessedBy(oPC,sItem);
 object oNote=GetObjectByTag("wp_rsinn001");

 if (oItem==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You said you had it. Where is it?");
  }

 else
  {
   if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
    {
     CreateItemOnObject("rsinnkey001",oPC);
     SetMapPinEnabled(oNote,1);
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
    }

   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}

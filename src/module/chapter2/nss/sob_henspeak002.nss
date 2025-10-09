void main()
{
 object oPC=GetClickingObject();
 object oHench=GetHenchman(oPC,1);
 int nHench=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oKey=GetItemPossessedBy(oHench,"sewerkey004");

 SpeakOneLinerConversation();

 if (GetIsObjectValid(oHench) && nHench < 1 && GetIsObjectValid(oKey))
  {
   AssignCommand(oHench,SpeakString("I'm carrying a key for this door, remember. You should take it."));
  }

 else if (GetIsObjectValid(oHench) && nHench < 1)
  {
   AssignCommand(oHench,SpeakString("I thought I gave you the key for this door? What did you do with it?"));
  }
}

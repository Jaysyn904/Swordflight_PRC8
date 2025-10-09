void main()
{
 object oPC=GetFirstPC();
 object oWagu=GetObjectByTag("wagu01");
 int nUser=GetUserDefinedEventNumber();
 //object oPoint=GetObjectByTag("wagupt001");
 location lPoint=GetLocation(oPC);

 if (nUser==100)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   SendMessageToPC(oPC,"The inn is now clear of rats. Before you can bask in the satisfaction of a job well done, however, a wererat suddenly appears out of the shadows!");
   CreateObject(OBJECT_TYPE_CREATURE,"wagu01",lPoint);
   //The following doesn't seem to work, and was switched to Wagu's HB script:
   //AssignCommand(GetObjectByTag("wagu01"),ActionMoveToObject(oPC,TRUE));
   //AssignCommand(oPC,ClearAllActions(TRUE));
   //AssignCommand(oWagu,ActionStartConversation(oPC));
  }
}

void main()
{
 object oPC=GetClickingObject();
 object oHench=GetHenchman(oPC,1);
 int nHench=GetLocalInt(OBJECT_SELF,"PCTALK");

 SpeakOneLinerConversation();

 if (GetIsObjectValid(oHench) && nHench < 1)
  {
   AssignCommand(oHench,SpeakString("Let's try the grate in the room we passed. It might offer an alternate route."));
  }
}

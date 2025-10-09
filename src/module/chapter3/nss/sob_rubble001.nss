void main()
{
 object oPC=GetLastUsedBy();
 object oSpeak=GetNearestObjectByTag("specrubble002");

 AssignCommand(oSpeak,ActionStartConversation(oPC));
}

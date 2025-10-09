void main()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"YOURJUMP");
 object oJump=GetObjectByTag(sTag);
 location lJump=GetLocation(oJump);

 AssignCommand(oPC,JumpToLocation(lJump));
 SendMessageToPC(oPC,"You peacefully exit this location.");
}

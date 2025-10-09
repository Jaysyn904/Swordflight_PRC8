void main()
{
 object oPC=GetLastUsedBy();
 location lStart=GetLocation(GetObjectByTag("wp_zekcut001")); //wp_startcut001

 AssignCommand(oPC,JumpToLocation(lStart));
}

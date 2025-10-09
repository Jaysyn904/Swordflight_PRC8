void main()
{
 object oPC=GetPCSpeaker();
 location lJumpA=GetLocation(GetObjectByTag("wp_ulcast001"));
 int nTime=24+d6();

 AssignCommand(oPC,JumpToLocation(lJumpA));
 SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

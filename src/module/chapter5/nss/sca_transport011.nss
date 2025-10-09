void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_frago001"));
 int nTime=6+d4();

 AssignCommand(oPC,JumpToLocation(lJump));
 SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

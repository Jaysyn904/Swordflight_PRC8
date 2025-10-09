void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_rogquest001"));
 int nTime=18+d6();

 AssignCommand(oPC,JumpToLocation(lJump));
 SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

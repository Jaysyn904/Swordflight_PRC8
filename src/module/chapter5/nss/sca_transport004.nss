void main()
{
 object oPC=GetPCSpeaker();
 location lJumpA=GetLocation(GetObjectByTag("wp_drdquest008"));
 location lJumpB=GetLocation(GetObjectByTag("wp_drdquest008"));
 int nTime=18+d6();
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_drdquest002")
  {
   AssignCommand(oPC,JumpToLocation(lJumpB));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(lJumpA));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

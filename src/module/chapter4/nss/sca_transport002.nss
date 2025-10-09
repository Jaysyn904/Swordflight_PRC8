void main()
{
 object oPC=GetPCSpeaker();
 location lJumpA=GetLocation(GetObjectByTag("wp_sharpwood003"));
 location lJumpB=GetLocation(GetObjectByTag("wp_sharpwood004"));
 location lJumpC=GetLocation(GetObjectByTag("wp_sharpwood001"));
 int nAmbushB=GetLocalInt(GetModule(),"AMBUSHB");
 int nAmbushC=GetLocalInt(GetModule(),"AMBUSHC");
 int nTime=25+d4();

 if (nAmbushB < 1)
  {
   AssignCommand(oPC,JumpToLocation(lJumpB));
   SetTime(GetTimeHour()+(nTime/2),GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(GetModule(),"AMBUSHB",1);
  }

 else if (nAmbushC < 1)
  {
   AssignCommand(oPC,JumpToLocation(lJumpC));
   SetTime(GetTimeHour()+(nTime/2),GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(GetModule(),"AMBUSHC",1);
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(lJumpA));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

void main()
{
 object oPC=GetPCSpeaker();
 location lJumpA=GetLocation(GetObjectByTag("wp_nashkel003"));
 location lJumpB=GetLocation(GetObjectByTag("wp_nashkel004"));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nTime=20+d6();
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHD");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 location lJumpC=GetLocation(GetObjectByTag("wp_palambush001"));

 if (nAmbush < 1 && fQuest > 2.0)
  {
   AssignCommand(oPC,JumpToLocation(lJumpC));
   SetTime(GetTimeHour()+(nTime/2),GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(GetModule(),"AMBUSHD",1);
  }

 else if (nDir==1)
  {
   AssignCommand(oPC,JumpToLocation(lJumpA));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(lJumpB));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

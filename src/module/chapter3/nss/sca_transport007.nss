void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nTravel=GetLocalInt(oMod,"TRAVELPOINT");
 int nTime=15*nTravel;
 int nRaid=GetLocalInt(oMod,"RAIDLESS");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nTravel==0)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans001")));
   SetTime(GetTimeHour()+16,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",1);
  }

 else if (nTravel==1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans001")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==2 && GetLocalInt(oMod,"RAIDENC") == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans103")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==2 && GetLocalInt(oMod,"PALENC") == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans101")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans003")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==3)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans005")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==4)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans009")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==5)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans011")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==6)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans013")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (nTravel==7)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans015")));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

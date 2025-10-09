void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nTravel=GetLocalInt(oMod,"TRAVELPOINT")+1;
 int nRaid=GetLocalInt(oMod,"RAIDLESS");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nTravel==1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans001")));
   SetTime(GetTimeHour()+16,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
  }

 else if (nTravel==2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans003")));
   SetTime(GetTimeHour()+10,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
  }

 else if (nTravel==3 && nAlign==ALIGNMENT_EVIL && GetLocalInt(oMod,"PALENC") < 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans101")));
   SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"PALENC",1);
  }

 else if (nTravel==3 && nRaid < 1 && GetLocalInt(oMod,"RAIDENC") < 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans103")));
   SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"RAIDENC",1);
  }

 else if (nTravel==3)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans005")));
   SetTime(GetTimeHour()+14,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
   SetLocalInt(oMod,"PALENC",2);
   SetLocalInt(oMod,"RAIDENC",2);
  }

 else if (nTravel==4)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans009")));
   SetTime(GetTimeHour()+20,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
  }

 else if (nTravel==5)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans011")));
   SetTime(GetTimeHour()+15,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
  }

 else if (nTravel==6)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans013")));
   SetTime(GetTimeHour()+15,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
  }

 else if (nTravel==7)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans015")));
   SetTime(GetTimeHour()+15,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
  }

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

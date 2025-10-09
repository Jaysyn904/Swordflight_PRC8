void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nTravel=GetLocalInt(oMod,"TRAVELPOINT");
 int nTime=15*nTravel;
 int nRaid=GetLocalInt(oMod,"RAIDLESS");
 int nAlign=GetAlignmentGoodEvil(oPC);

 //DoSinglePlayerAutoSave();

 if (GetLocalInt(oMod,"ELFBOOKQUEST") > 0)
  {
   DelayCommand(0.5,AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans017"))));
   SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",8);
  }

 else if (GetLocalInt(oMod,"HUMANBOOKQUEST") > 0)
  {
   DelayCommand(0.5,AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans018"))));
   SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",8);
  }

 else if (GetLocalInt(oMod,"ORCBOOKQUEST") > 0)
  {
   DelayCommand(0.5,AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans019"))));
   SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",8);
  }

 DelayCommand(5.5,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

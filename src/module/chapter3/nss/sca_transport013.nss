void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nTravel=GetLocalInt(oMod,"TRAVELPOINT");
 int nTime=15*nTravel;
 int nRaid=GetLocalInt(oMod,"RAIDLESS");
 int nAlign=GetAlignmentGoodEvil(oPC);

 //DoSinglePlayerAutoSave();

 if (GetLocalInt(oMod,"DWARFBOOKQUEST") > 0)
  {
   DelayCommand(0.5,AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_easttrans014"))));
   SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",8);
  }

 else if (GetLocalInt(oMod,"GNOMEBOOKQUEST") > 0)
  {
   DelayCommand(0.5,AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_easttrans015"))));
   SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",8);
  }

 else if (GetLocalInt(oMod,"HALFLINGBOOKQUEST") > 0)
  {
   DelayCommand(0.5,AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_easttrans016"))));
   SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",8);
  }

 DelayCommand(5.5,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

void main()
{
 object oPC=GetPCSpeaker();
 location lJumpA=GetLocation(GetObjectByTag("wp_henchmerc003"));
 location lJumpB=GetLocation(GetObjectByTag("wp_candletrans002"));
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHE");
 int nTime=24+d6();
 string sTag=GetTag(GetArea(oPC));
 object oBook=GetItemPossessedBy(oPC,"candlebook001");

 if (!GetIsObjectValid(oBook))
  {
   AssignCommand(oPC,SpeakString("If we're going to Candlekeep now, I should remember to bring the book we need to get in."));
   SendMessageToPC(oPC,"You should not depart for Candlekeep without the special book required for entrance there.");
  }

 else if (nAmbush < 1)
  {
   AssignCommand(oPC,JumpToLocation(lJumpB));
   SetLocalInt(GetModule(),"AMBUSHE",1);
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else if (sTag=="ar_ambush005")
  {
   AssignCommand(oPC,JumpToLocation(lJumpA));
   SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(lJumpA));
   SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
  }

 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

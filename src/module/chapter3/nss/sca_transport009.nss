void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nTravel=GetLocalInt(oMod,"TRAVELPOINT")+1;
 int nRaid=GetLocalInt(oMod,"RAIDLESS");
 int nAlign=GetAlignmentGoodEvil(oPC);
 object oAch=GetObjectByTag("achillan001");
 object oWP=GetObjectByTag("wp_northtrans104");

 if (nTravel==9)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans020")));
   SetTime(GetTimeHour()+25,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
   DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
  }

 else if (nTravel==10)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans022")));
   SetTime(GetTimeHour()+50,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"TRAVELPOINT",nTravel);
   SetImmortal(oAch,FALSE);
   DestroyObject(oAch,0.1);
   DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel. A little to the south, you hear the sounds of battle, though they seem to be fading.",oPC));
  }

 else if (nRaid < 1 && nTravel==11 && GetLocalInt(oMod,"RAIDENC") < 3)
  {
   AssignCommand(oPC,JumpToObject(oWP));
   SetEncounterActive(TRUE,GetObjectByTag("enc_orc102"));
   SetEncounterActive(TRUE,GetObjectByTag("enc_orc103"));
   SetEncounterActive(TRUE,GetObjectByTag("enc_giant101"));
   SetEncounterActive(TRUE,GetObjectByTag("enc_giant102"));
   DestroyObject(GetNearestObjectByTag("pl_transport002",oWP),0.1);
   DestroyObject(GetNearestObjectByTag("tg_transition002",oWP),0.1);
   SetMapPinEnabled(oWP,0);
   SetTime(GetTimeHour()+d10(),GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"RAIDENC",3);
   DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
  }

 else if (nTravel==11 && nAlign==ALIGNMENT_EVIL && GetLocalInt(oMod,"PALENC") < 3)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_northtrans106")));
   SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalInt(oMod,"PALENC",3);
   DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
  }


 else if (nTravel==11)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_gatea001")));
   SetTime(GetTimeHour()+(20+d10()),GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   DelayCommand(5.0,FloatingTextStringOnCreature("After a long journey, you arrive back in Zazesspur.",oPC));
  }
}

void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_candletrans001"));
 int nTime=24+d6();
 object oDoor=GetObjectByTag("dr_candlekeep001");
 object oQrd=GetObjectByTag("quord001");

 AssignCommand(oPC,JumpToLocation(lJump));
 SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));

 if (GetLocked(oDoor)==FALSE && GetIsObjectValid(oQrd) && GetAssociateType(oQrd)==ASSOCIATE_TYPE_NONE)
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   DelayCommand(0.1,SetLocked(oDoor,TRUE));
   DestroyObject(oQrd);
  }
}

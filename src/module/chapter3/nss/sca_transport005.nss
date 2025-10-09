void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_gatea001");
 int nTravel=GetLocalInt(GetModule(),"TRAVELPOINT");
 int nTime=15*nTravel;

 AssignCommand(oPC,JumpToObject(oJump));
 SetTime(GetTimeHour()+nTime,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 DelayCommand(5.0,FloatingTextStringOnCreature("Hours pass as you travel.",oPC));
}

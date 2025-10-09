void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_sunkruin001");
 object oPort=GetObjectByTag("shipportal002");

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(GetObjectByTag("namal001"),"PCTALK",4);
 SetLocalInt(oPC,"ACTIVEMAGIC",1);
 AssignCommand(oPC,JumpToObject(oJump));
 DelayCommand(5.0,ExecuteScript("s_sunktimer001",oPort));
}

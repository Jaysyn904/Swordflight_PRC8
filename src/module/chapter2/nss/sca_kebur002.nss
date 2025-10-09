void main()
{
 object oPC=GetPCSpeaker();

 SetLocalInt(GetModule(),"MEAL",TRUE);
 CreateItemOnObject("snack001",oPC);
}

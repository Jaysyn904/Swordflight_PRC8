void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oArea,"PCHERE",TRUE);
 DelayCommand(10.0,ExecuteScript("s_penalty001",oArea));
}

void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 object oHamad=GetObjectByTag("hamad001");

 if (!GetIsPC(oPC))
  return;

 if (nQuest==5)
  {
   DelayCommand(1.0,AssignCommand(oPC,ActionStartConversation(oHamad)));
  }
}

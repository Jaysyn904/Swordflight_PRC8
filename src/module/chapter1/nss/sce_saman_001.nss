void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk == 3)
  {
   AssignCommand(oPC,ClearAllActions());
   ClearAllActions();
   ActionStartConversation(oPC);
  }

 else if (nTalk ==6)
  {
   DelayCommand(3.0,JumpToObject(GetObjectByTag("samanjump003")));
  }

}

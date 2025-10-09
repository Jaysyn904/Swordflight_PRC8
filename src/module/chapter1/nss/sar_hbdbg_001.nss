//Debugging Script due to Saman sometimes failing to jump in.
void main()
{
 object oSaman=GetObjectByTag("Saman01");

 if (GetLocalInt(GetModule(),"CARAVAN")==1 && GetLocalInt(oSaman,"PCTALK")==3 && !IsInConversation(oSaman))
  {
   AssignCommand(oSaman,JumpToObject(GetObjectByTag("samanjump001")));
   DelayCommand(1.0,AssignCommand(oSaman,ActionStartConversation(GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC))));
  }
}

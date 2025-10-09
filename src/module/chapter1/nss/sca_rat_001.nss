void main()
{
  SetLocalInt(GetModule(),"RATPLOT",2);

 object oPC=GetPCSpeaker();
 object oRat=GetFirstFactionMember(OBJECT_SELF,FALSE);

 GiveXPToCreature(oPC,125); //8: 225, 6: 185, 5: 150 4:125
 AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,2);

 while (oRat != OBJECT_INVALID)
  {
   AssignCommand(oRat,ActionMoveAwayFromObject(oPC,FALSE,20.0));
   DestroyObject(oRat,5.0);

   oRat=GetNextFactionMember(OBJECT_SELF,FALSE);
  }

 SignalEvent(GetArea(OBJECT_SELF),EventUserDefined(100));
}

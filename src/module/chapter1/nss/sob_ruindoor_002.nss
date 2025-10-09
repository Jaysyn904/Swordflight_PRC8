void main()
{
 object oPC=GetLastOpenedBy();
 object oDoor=GetNearestObjectByTag("ruindoor103");
 object oHench=GetObjectByTag("zarala001");
 float fDistance=GetDistanceBetween(oPC, oHench);

 if (GetAssociateType(oHench) == ASSOCIATE_TYPE_HENCHMAN && fDistance > 10.0)
    {
     AssignCommand(oHench,JumpToObject(oPC));
    }

 if (GetIsOpen(oDoor))
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
  }

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins") < 2)
  {
   SetLocked(oDoor,TRUE);
   SetLocalInt(oDoor,"PCTALK",2);
   FloatingTextStringOnCreature("As you open this door, the one behind you slams shut.",oPC);
   AddJournalQuestEntry("j_ruins",2,oPC);
  }
}

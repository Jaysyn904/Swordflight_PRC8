void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oTrooperA=GetObjectByTag("mmsoldier101");
 object oTrooperB=GetObjectByTag("mmsoldier102");
 object oMove=GetObjectByTag("wp_orcmtn001");

 if (nTalk < 1)
  {
   AddJournalQuestEntry("j_orcmtn",1,oPC);
   SetLocalInt(GetModule(),"MMORCQUEST",1);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

 ActionMoveToObject(oMove,TRUE);

 if (GetIsObjectValid(oTrooperA) && !GetIsDead(oTrooperA))
  {
   SendMessageToPC(oPC,"Bonus XP for keeping a soldier alive:");
   GiveXPToCreature(oPC,25);
   AssignCommand(oTrooperA,ActionMoveToObject(oMove,TRUE));
   DestroyObject(oTrooperA,10.0);
  }

 if (GetIsObjectValid(oTrooperB) && !GetIsDead(oTrooperB))
  {
   SendMessageToPC(oPC,"Bonus XP for keeping a soldier alive:");
   GiveXPToCreature(oPC,25);
   AssignCommand(oTrooperB,ActionMoveToObject(oMove,TRUE));
   DestroyObject(oTrooperB,10.0);
  }

 DestroyObject(OBJECT_SELF,10.0);
}

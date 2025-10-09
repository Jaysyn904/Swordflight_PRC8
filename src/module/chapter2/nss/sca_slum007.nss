void main()
{
 object oPC=GetPCSpeaker();
 object oRope=GetObjectByTag("pl_ropetrans602");
 int nXP=GetJournalQuestExperience("j_slumeeA");
 object oCmnr=GetObjectByTag("commoner604");

 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oCmnr,"PCTALK",3);
 ActionMoveToObject(oRope,TRUE);
 DestroyObject(OBJECT_SELF,8.0);
}

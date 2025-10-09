//s_cutscene002
void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(oPC);
 int nDone=GetLocalInt(oArea,"CUTDONE");
 int nAlign=GetAlignmentGoodEvil(oPC);
 object oDryad=GetObjectByTag("dryad001");
 object oBearA=GetObjectByTag("beardire101");
 object oBearB=GetObjectByTag("beardire102");
 object oBearC=GetObjectByTag("beardire103");
 object oMarz=GetObjectByTag("marzak001");
 object oComp=GetItemPossessedBy(oMarz,"kozjump001");

 if (nDone==2)
  return;

 if (nAlign==ALIGNMENT_EVIL)
  {
   SetLocalInt(GetModule(),"KOZEVIL",TRUE);
   SetLocalInt(oDryad,"COMBAT",TRUE);
   SetIsTemporaryEnemy(oPC,oDryad);
   SetIsTemporaryEnemy(oPC,oBearA);
   SetIsTemporaryEnemy(oPC,oBearB);
   SetIsTemporaryEnemy(oPC,oBearC);
   SetPickpocketableFlag(oComp,FALSE);
  }

 SetLocalString(oDryad,"X2_SPECIAL_COMBAT_AI_SCRIPT","sai_druid001");
 SetLocalInt(oArea,"CUTDONE",2);
}

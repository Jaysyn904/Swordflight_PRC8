//Companion script to st_speaker001 - place in OnExit of a trigger using that in OnEnter
void main()
{
 object oExit=GetExitingObject();
 string sTag=GetTag(oExit);
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest > 3.3)
  return;

 if (GetIsInCombat(oExit))
  return;

 if (sTag=="quord001")
  {
   AssignCommand(oExit,ClearAllActions());
   AssignCommand(oExit,ActionMoveToObject(GetNearestObjectByTag("wp_quord001")));
  }
}

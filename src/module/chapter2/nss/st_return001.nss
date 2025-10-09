//Companion script to st_speaker001 - place in OnExit of a trigger using that in OnEnter
void main()
{
 object oExit=GetExitingObject();
 string sTag=GetTag(oExit);

 if (GetIsInCombat(oExit))
  return;

 if (sTag==GetLocalString(OBJECT_SELF,"MYSPEAKER"))
  {
   AssignCommand(oExit,ClearAllActions());
   AssignCommand(oExit,ActionMoveToObject(GetNearestObjectByTag("wp_return_"+sTag)));
  }
}

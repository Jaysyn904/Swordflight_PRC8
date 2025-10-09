void main()
{
 object oRun=GetNearestObjectByTag("wp_leavept001");

 ActionMoveToObject(oRun,TRUE);
 DestroyObject(OBJECT_SELF,10.0);
}

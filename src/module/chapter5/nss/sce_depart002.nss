void main()
{
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);

 SetIsDestroyable(TRUE,FALSE,FALSE);
 AssignCommand(OBJECT_SELF,ActionMoveToObject(oDoor,TRUE));
 DestroyObject(OBJECT_SELF,5.0);
}

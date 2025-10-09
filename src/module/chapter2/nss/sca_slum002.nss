void main()
{
 object oCmnrA=OBJECT_SELF;
 object oCmnrB=GetObjectByTag("ratcmnr102");
 object oCmnrC=GetObjectByTag("ratcmnr103");
 object oCmnrD=GetObjectByTag("ratcmnr104");
 object oCmnrE=GetObjectByTag("ratcmnr105");
 object oCmnrF=GetObjectByTag("ratcmnr106");
 object oCmnrG=GetObjectByTag("ratcmnr107");
 object oDoor=GetObjectByTag("dr_sewerdoor504");

 ActionMoveToObject(oDoor,TRUE);
 AssignCommand(oCmnrB,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oCmnrC,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oCmnrD,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oCmnrE,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oCmnrF,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oCmnrG,ActionMoveToObject(oDoor,TRUE));
 DestroyObject(oCmnrA,5.0);
 DestroyObject(oCmnrB,5.0);
 DestroyObject(oCmnrC,5.0);
 DestroyObject(oCmnrD,5.0);
 DestroyObject(oCmnrE,5.0);
 DestroyObject(oCmnrF,5.0);
 DestroyObject(oCmnrG,5.0);
}

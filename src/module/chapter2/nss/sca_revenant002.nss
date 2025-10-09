void main()
{
 object oTomb=GetObjectByTag("pl_revtomb001");

 ActionMoveToObject(oTomb);
 DestroyObject(OBJECT_SELF,6.0);
}

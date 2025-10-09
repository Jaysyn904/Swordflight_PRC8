//Check if Zarala is a henchman and is close enough to talk
int StartingConditional()
{
 object oHench = GetObjectByTag("zarala001");
 float fDistance = GetDistanceBetween(OBJECT_SELF, oHench);

 if (GetAssociateType(oHench) == ASSOCIATE_TYPE_HENCHMAN && fDistance < 10.0
     && GetLocalInt(OBJECT_SELF,"ZARTALK") < 1)
    {
        return TRUE;
    }
    return FALSE;
}

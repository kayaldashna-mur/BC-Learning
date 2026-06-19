xmlport 50112 RitemXmlExport
{
    direction = export;
    Format = VariableText;
    fieldseparator = ',';
    textencoding = UTF8;


    schema
    {
        textelement(NodeName1)
        {
            tableelement(Items; RitemTable)
            {

                fieldattribute(Item_No; Items.ItemNo)
                {

                }
                fieldattribute(Description; Items.Description)
                {

                }
                fieldattribute(UnitPrice; Items.UnitPrice)
                {

                }

            }
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                    // field(Name; SourceExpression)
                    // {

                    // }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(ActionName)
                {

                }
            }
        }
    }

    var
        myInt: Integer;
}
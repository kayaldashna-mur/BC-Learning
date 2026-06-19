xmlport 50111 RitemXmlImport
{
    direction = import;
    Format = VariableText;
    fieldseparator = ',';
    textencoding = UTF8;


    schema
    {
        textelement(NodeName1)
        {
            tableelement(Items; RitemTable)
            {
                autosave = true;                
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
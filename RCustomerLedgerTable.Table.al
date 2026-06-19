table 50104 RCustomerLedgerTable
{
    DataClassification = ToBeClassified;
    DrillDownPageId = RCustomerLedgerList;
    

    fields
    {
        field(1; DocumentNo; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; DocumentType; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;
        }
        field(3; CustomerLedgerNo; code[20])
        {
            DataClassification = ToBeClassified;
        }
        // field(4; CustomerId; Text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }

        field(5; OrderDate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Status; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;
        }
        field(7; EntryNo; integer)
        {
            DataClassification = ToBeClassified;
            autoIncrement = true;
        }
        field(8; TotalAmount; Decimal)
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(Key1; EntryNo)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}
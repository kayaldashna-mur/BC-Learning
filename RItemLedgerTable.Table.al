table 50106 RItemLedgerTable
{
    DataClassification = ToBeClassified;
    DrillDownPageId = RItemLedgerList;

    fields
    {
        field(1; EntryNo; Integer)
        {
            DataClassification = ToBeClassified;
            autoIncrement = true;

        }
        field(2; ItemNo; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(3; UnitPrice; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(4; Inventory; integer)
        {
            DataClassification = ToBeClassified;

        }

        field(5; DocNo; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(6; PostingDate; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(7; CustomerNo; Code[20])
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
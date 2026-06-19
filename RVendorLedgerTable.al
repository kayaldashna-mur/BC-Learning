table 50112 RVendorLedgerTable
{
    DataClassification = ToBeClassified;
    DrillDownPageId = "RVendorLedgerList";

    fields
    {
        field(1; EntryNo; Integer)
        {
            DataClassification = ToBeClassified;
            autoIncrement = true;
        }
        field(2; DocumentNo; Code[10])
        {
            DataClassification = ToBeClassified;

        }
        field(3; DocumentType; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;

        }
        field(4; VendorLedgerNo; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(5; OrderDate; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(6; Status; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;

        }
        field(7; TotalAmount; Decimal)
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
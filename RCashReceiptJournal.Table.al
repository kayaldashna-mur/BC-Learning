table 50103 RCashReceiptJournal
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; EntryNo; Integer)
        {
            DataClassification = ToBeClassified;
            autoIncrement = true;
        }
        field(2; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;

        }
        field(3; "Document Type"; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Account Type"; Enum accountType)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Account No"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = RCustomerTable.CustomerId;
        }
        field(6; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Cash Document No."; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "No Series"; code[20])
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
    var
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        if "Cash Document No." = '' then begin
            setupseries.Get();
            setupseries.TestField("Cash DocNo.");
            "No Series" := setupseries."Cash DocNo.";
            "Cash Document No." := noseries.GetNextNo("No Series");
        end;
    end;

    procedure AssistEdit(OldRCashReceiptJournal: Record RCashReceiptJournal): Boolean
    var
        CashReceipt: Record RCashReceiptJournal;
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        CashReceipt := Rec;
        setupseries.Get();
        setupseries.TestField("Cash DocNo.");
        if noseries.LookupRelatedNoSeries(setupseries."Cash DocNo.", OldRCashReceiptJournal."No Series", CashReceipt."No Series") then begin
            CashReceipt."Cash Document No." := noseries.GetNextNo(CashReceipt."No Series");
            Rec := CashReceipt;
            exit(true);
        end;
    end;

    var
        NoSeries: Codeunit "No. Series";

}

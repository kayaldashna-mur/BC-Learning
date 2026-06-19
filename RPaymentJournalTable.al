table 50114 RPaymentJournalTable
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; EntryNo; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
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
            TableRelation = RVendorTable.VendorNo;
        }
        field(6; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Payment Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(9; "No Series"; Code[20])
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
        if "Payment Document No." = '' then begin
            setupseries.Get();
            setupseries.TestField("Payment DocNo.");
            "No Series" := setupseries."Payment DocNo.";
            "Payment Document No." := noseries.GetNextNo("No Series");
        end;
    end;

    procedure AssistEdit(OldRPaymentJournalTable: Record RPaymentJournalTable): Boolean
    var
        PaymentJournal: Record RPaymentJournalTable;
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        PaymentJournal := Rec;
        setupseries.Get();
        setupseries.TestField("Payment DocNo.");
        if noseries.LookupRelatedNoSeries(setupseries."Payment DocNo.", OldRPaymentJournalTable."No Series", PaymentJournal."No Series") then begin
            PaymentJournal."Payment Document No." := noseries.GetNextNo(PaymentJournal."No Series");
            Rec := PaymentJournal;
            exit(true);
        end;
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

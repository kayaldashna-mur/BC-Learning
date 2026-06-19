table 50108 RSalesHeaderTable
{
    DataClassification = ToBeClassified;
    LookupPageId = RSalesHeaderList;

    fields
    {
        field(1; DocId; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; CustomerId; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                cust.get(CustomerId);
                cust.TestField(IsBlocked, false)

            end;
        }
        field(3; OrderDate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; TotalAmount; Decimal)
        {
            FieldClass = FlowField;
            editable = false;
            CalcFormula = Sum("RSalesLineTable".LineAmount where(DocumentNo = field(DocId)));

        }
        field(5; Type; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;
        }
        field(6; ExternalDocumentNo; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                validateExternalDocumentNo: Codeunit Codeunit_CustomerPost;
            begin
                validateExternalDocumentNo.OpenExternalDocument(Rec);
                validateExternalDocumentNo.postedExternalDocument(Rec);
            end;
        }
        field(7; "No Series"; code[20])
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; DocId)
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
        cust: Record RCustomerTable;

    trigger OnInsert()
    var
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        if DocId = '' then begin
            setupseries.Get();
            setupseries.TestField(DocId);
            "No Series" := setupseries.DocId;
            DocId := noseries.GetNextNo("No Series");
        end;
    end;


    procedure AssistEdit(OldCust: Record RsalesHeaderTable): Boolean
    var
        Document: Record RsalesHeaderTable;
        noseries: Codeunit "No. Series";
        setupseries: Record RSetupTable;
    begin
        Document := Rec;
        setupseries.Get();
        setupseries.TestField(DocId);
        if noSeries.LookupRelatedNoSeries(setupseries.DocId, OldCust."No Series", Document."No Series") then begin
            Document.DocId := NoSeries.GetNextNo(Document."No Series");
            Rec := Document;
            exit(true);
        end;
    end;

}
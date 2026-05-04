      ******************************************************************
      * X937REC -- X9.37 / X9.100-187 record layouts.
      * Each record is 80-byte fixed when carried in flat datasets, or
      * 4-byte length-prefixed (big-endian, EBCDIC files use binary
      * length per ANS X9.100-180 framing) when carried in variable mode.
      *
      * Amount fields on the wire are PIC 9(10) cents (no sign, no
      * decimal). Carry internally as S9(13)V99 COMP-3 to allow signed
      * adjustments.
      ******************************************************************

      *>--- 01 File Header Record -------------------------------------
       01  X937-FILE-HEADER.
           05  X937-FH-RECTYPE         PIC X(02).
           05  X937-FH-STD-LEVEL       PIC X(02).
           05  X937-FH-TEST-IND        PIC X(01).
           05  X937-FH-IMM-DEST-RT     PIC 9(09).
           05  X937-FH-IMM-ORIG-RT     PIC 9(09).
           05  X937-FH-FILE-CRDATE     PIC 9(08).
           05  X937-FH-FILE-CRTIME     PIC 9(04).
           05  X937-FH-RESEND-IND      PIC X(01).
           05  X937-FH-IMM-DEST-NAME   PIC X(18).
           05  X937-FH-IMM-ORIG-NAME   PIC X(18).
           05  X937-FH-FILE-ID-MOD     PIC X(01).
           05  X937-FH-COUNTRY-CODE    PIC X(02).
           05  X937-FH-USER-FIELD      PIC X(04).
           05  X937-FH-RESERVED        PIC X(01).

      *>--- 10 Cash Letter Header Record ------------------------------
       01  X937-CL-HEADER.
           05  X937-CH-RECTYPE         PIC X(02).
           05  X937-CH-COL-TYPE        PIC X(02).
           05  X937-CH-DEST-RT         PIC 9(09).
           05  X937-CH-ECE-INST-RT     PIC 9(09).
           05  X937-CH-CL-BUS-DATE     PIC 9(08).
           05  X937-CH-CL-CRDATE       PIC 9(08).
           05  X937-CH-CL-CRTIME       PIC 9(04).
           05  X937-CH-CL-REC-TYPE-IND PIC X(01).
           05  X937-CH-CL-DOC-TYPE-IND PIC X(01).
           05  X937-CH-CL-ID           PIC X(08).
           05  X937-CH-ORIG-CONTACT    PIC X(14).
           05  X937-CH-ORIG-PHONE      PIC X(10).
           05  X937-CH-FED-WORK-TYPE   PIC X(01).
           05  X937-CH-USER-FIELD      PIC X(02).
           05  X937-CH-RESERVED        PIC X(01).

      *>--- 20 Bundle Header Record -----------------------------------
       01  X937-BUN-HEADER.
           05  X937-BH-RECTYPE         PIC X(02).
           05  X937-BH-COL-TYPE        PIC X(02).
           05  X937-BH-DEST-RT         PIC 9(09).
           05  X937-BH-ECE-INST-RT     PIC 9(09).
           05  X937-BH-BUN-BUS-DATE    PIC 9(08).
           05  X937-BH-BUN-CRDATE      PIC 9(08).
           05  X937-BH-BUN-ID          PIC X(10).
           05  X937-BH-BUN-SEQ-NUM     PIC X(04).
           05  X937-BH-CYCLE-NUM       PIC X(02).
           05  X937-BH-RETURN-LOC-RT   PIC 9(09).
           05  X937-BH-USER-FIELD      PIC X(05).
           05  X937-BH-RESERVED        PIC X(12).

      *>--- 25 Check Detail Record ------------------------------------
      *>    Forward-presentment item. The "amount" carries cents, no
      *>    decimal, no sign on the wire. The on-us field carries
      *>    serial / account / TC packed in MICR EBCDIC characters.
       01  X937-CHK-DETAIL.
           05  X937-CD-RECTYPE         PIC X(02).
           05  X937-CD-AUX-ON-US       PIC X(15).
           05  X937-CD-EPC             PIC X(01).
           05  X937-CD-PAYOR-RT        PIC 9(08).
           05  X937-CD-PAYOR-RT-CHK    PIC 9(01).
           05  X937-CD-ON-US           PIC X(20).
           05  X937-CD-AMOUNT          PIC 9(10).
           05  X937-CD-ITEM-SEQ-NUM    PIC 9(15).
           05  X937-CD-DOC-TYPE-IND    PIC X(01).
           05  X937-CD-RETURN-ACCEPT   PIC X(01).
           05  X937-CD-MICR-VALID-IND  PIC X(01).
           05  X937-CD-BOFD-IND        PIC X(01).
           05  X937-CD-CHK-DETAIL-CNT  PIC 9(02).
           05  X937-CD-CORR-IND        PIC X(01).
           05  X937-CD-ARCHIVE-TYPE    PIC X(01).

      *>--- 26 Check Detail Addendum A (BOFD) -------------------------
       01  X937-CHK-ADDA.
           05  X937-CA-RECTYPE         PIC X(02).
           05  X937-CA-RECNUM          PIC 9(02).
           05  X937-CA-BOFD-RT         PIC 9(09).
           05  X937-CA-BOFD-BUS-DATE   PIC 9(08).
           05  X937-CA-BOFD-ITEM-SEQ   PIC X(15).
           05  X937-CA-BOFD-DEPOSIT    PIC X(18).
           05  X937-CA-BOFD-DEP-BR     PIC X(05).
           05  X937-CA-PAYEE-NAME      PIC X(15).
           05  X937-CA-TRUNC-IND       PIC X(01).
           05  X937-CA-BOFD-CONV-IND   PIC X(01).
           05  X937-CA-BOFD-CORR-IND   PIC X(01).
           05  X937-CA-USER-FIELD      PIC X(03).
           05  X937-CA-RESERVED        PIC X(01).

      *>--- 50 Image View Detail --------------------------------------
       01  X937-IVD.
           05  X937-IV-RECTYPE         PIC X(02).
           05  X937-IV-IND-VIEW-IND    PIC X(02).
           05  X937-IV-IND-VIEW-FMT    PIC X(02).
           05  X937-IV-IND-VIEW-COMP   PIC X(02).
           05  X937-IV-VIEW-DATA-SIZE  PIC 9(07).
           05  X937-IV-VIEW-SIDE-IND   PIC X(01).
           05  X937-IV-VIEW-DESCRIPTOR PIC X(02).
           05  X937-IV-DIGITAL-SIG-IND PIC X(01).
           05  X937-IV-DIG-SIG-METHOD  PIC X(02).
           05  X937-IV-SECURITY-KEY    PIC 9(05).
           05  X937-IV-PROT-DATA-START PIC 9(07).
           05  X937-IV-PROT-DATA-LEN   PIC 9(07).
           05  X937-IV-IMG-RECREATE-IND PIC X(01).
           05  X937-IV-USER-FIELD      PIC X(08).
           05  X937-IV-RESERVED        PIC X(15).

      *>--- 52 Image View Data ----------------------------------------
      *>    Variable-length: header is 117 bytes; image bytes follow.
      *>    The LENGTH field counts the header bytes plus the binary
      *>    image bytes (TIFF G4 stream).
       01  X937-IVDATA.
           05  X937-ID-RECTYPE         PIC X(02).
           05  X937-ID-ECE-RT          PIC 9(09).
           05  X937-ID-BUN-BUS-DATE    PIC 9(08).
           05  X937-ID-CYCLE-NUM       PIC X(02).
           05  X937-ID-ITEM-SEQ-NUM    PIC X(15).
           05  X937-ID-CLIPPING-ORIG   PIC X(04).
           05  X937-ID-CLIPPING-COORD  PIC X(16).
           05  X937-ID-LEN-IMG-REF-KEY PIC 9(04).
           05  X937-ID-IMG-REF-KEY     PIC X(34).
           05  X937-ID-LEN-DIG-SIG     PIC 9(05).
           05  X937-ID-DIG-SIG         PIC X(00).
           05  X937-ID-LEN-IMG-DATA    PIC 9(07).
           05  X937-ID-IMG-DATA        PIC X(00).

      *>--- 70 Bundle Control -----------------------------------------
       01  X937-BUN-CONTROL.
           05  X937-BC-RECTYPE         PIC X(02).
           05  X937-BC-ITEM-COUNT      PIC 9(04).
           05  X937-BC-TOTAL-AMOUNT    PIC 9(12).
           05  X937-BC-MICR-VALID-CNT  PIC 9(05).
           05  X937-BC-IMG-COUNT       PIC 9(05).
           05  X937-BC-USER-FIELD      PIC X(20).
           05  X937-BC-RESERVED        PIC X(29).

      *>--- 90 Cash Letter Control ------------------------------------
       01  X937-CL-CONTROL.
           05  X937-CC-RECTYPE         PIC X(02).
           05  X937-CC-BUNDLE-COUNT    PIC 9(06).
           05  X937-CC-ITEM-COUNT      PIC 9(08).
           05  X937-CC-TOTAL-AMOUNT    PIC 9(14).
           05  X937-CC-IMG-COUNT       PIC 9(09).
           05  X937-CC-ECE-INST-NAME   PIC X(18).
           05  X937-CC-SETTLEMENT-DATE PIC 9(08).
           05  X937-CC-RESERVED        PIC X(15).

      *>--- 99 File Control -------------------------------------------
       01  X937-FILE-CONTROL.
           05  X937-FC-RECTYPE         PIC X(02).
           05  X937-FC-CL-COUNT        PIC 9(06).
           05  X937-FC-TOT-REC-COUNT   PIC 9(08).
           05  X937-FC-TOT-ITEM-COUNT  PIC 9(08).
           05  X937-FC-FILE-TOTAL-AMT  PIC 9(16).
           05  X937-FC-IMM-ORIG-CONTACT PIC X(14).
           05  X937-FC-IMM-ORIG-PHONE  PIC X(10).
           05  X937-FC-CR-FRB-IND      PIC X(01).
           05  X937-FC-RESERVED        PIC X(15).

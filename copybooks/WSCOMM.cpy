      ******************************************************************
      * WSCOMM -- shared working-storage: file status, totals, flags,
      * holiday calendar handle, and the running idempotency key.
      ******************************************************************

       01  WS-FILE-STATUS.
           05  WS-FS-ICL               PIC X(02).
           05  WS-FS-JRNL              PIC X(02).
           05  WS-FS-RPT               PIC X(02).
           05  WS-FS-HOLIDAY           PIC X(02).

       01  WS-COUNTERS.
           05  WS-FILE-ITEM-COUNT      PIC 9(09) COMP-3 VALUE ZERO.
           05  WS-FILE-CL-COUNT        PIC 9(06) COMP-3 VALUE ZERO.
           05  WS-FILE-REC-COUNT       PIC 9(09) COMP-3 VALUE ZERO.
           05  WS-FILE-IMG-COUNT       PIC 9(09) COMP-3 VALUE ZERO.
           05  WS-CL-ITEM-COUNT        PIC 9(08) COMP-3 VALUE ZERO.
           05  WS-CL-IMG-COUNT         PIC 9(09) COMP-3 VALUE ZERO.
           05  WS-CL-BUNDLE-COUNT      PIC 9(06) COMP-3 VALUE ZERO.
           05  WS-BUN-ITEM-COUNT       PIC 9(04) COMP-3 VALUE ZERO.
           05  WS-BUN-IMG-COUNT        PIC 9(05) COMP-3 VALUE ZERO.
           05  WS-MICR-VALID-COUNT     PIC 9(05) COMP-3 VALUE ZERO.

       01  WS-AMOUNTS.
      *    Amounts carried internally as signed packed 13.2.
           05  WS-FILE-TOTAL-AMT       PIC S9(13)V99 COMP-3 VALUE 0.
           05  WS-CL-TOTAL-AMT         PIC S9(13)V99 COMP-3 VALUE 0.
           05  WS-BUN-TOTAL-AMT        PIC S9(13)V99 COMP-3 VALUE 0.
           05  WS-ITEM-AMT             PIC S9(13)V99 COMP-3 VALUE 0.

       01  WS-FLAGS.
           05  WS-EOF-ICL              PIC X VALUE "N".
              88  ICL-EOF                  VALUE "Y".
           05  WS-IN-CASH-LETTER       PIC X VALUE "N".
              88  IN-CASH-LETTER           VALUE "Y".
           05  WS-IN-BUNDLE            PIC X VALUE "N".
              88  IN-BUNDLE                VALUE "Y".
           05  WS-CURRENT-ITEM-HAS-IMG PIC X VALUE "N".
              88  ITEM-HAS-IMAGE           VALUE "Y".

      *    Idempotency key for the journal: routing + amount cents +
      *    item-sequence-number. Two presentments of the same item are
      *    rejected as duplicates on this composite key.
       01  WS-IDEMP-KEY.
           05  WS-IK-RT                PIC 9(09).
           05  WS-IK-ITEM-SEQ          PIC 9(15).

       01  WS-DATES.
           05  WS-TODAY-YYYYMMDD       PIC 9(08).
           05  WS-DEADLINE-YYYYMMDD    PIC 9(08).
           05  WS-BUS-DAY-COUNT        PIC 9(03) COMP-3.

       01  WS-MISC.
           05  WS-RT-DIGITS.
               10  WS-RT-D OCCURS 9 TIMES PIC 9.
           05  WS-RT-WEIGHTS.
               10  FILLER PIC 9 VALUE 3.
               10  FILLER PIC 9 VALUE 7.
               10  FILLER PIC 9 VALUE 1.
               10  FILLER PIC 9 VALUE 3.
               10  FILLER PIC 9 VALUE 7.
               10  FILLER PIC 9 VALUE 1.
               10  FILLER PIC 9 VALUE 3.
               10  FILLER PIC 9 VALUE 7.
               10  FILLER PIC 9 VALUE 1.
           05  WS-RT-WEIGHTS-R REDEFINES WS-RT-WEIGHTS.
               10  WS-RT-W OCCURS 9 TIMES PIC 9.
           05  WS-RT-SUM               PIC 9(03) COMP-3.
           05  WS-IDX                  PIC S9(04) COMP.

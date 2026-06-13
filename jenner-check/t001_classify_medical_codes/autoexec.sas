options obs=100;

/* --------------------------------------------------------------------------
   Code lists derived from Code_Mapping_GitHub.xlsx.

   In Stim_Opi_MedCodes.sas these macro variables are built by
   PROC SQL ... SELECT compress(quote(CODE),' ') INTO :var SEPARATED BY ', '
   FROM code, where `code` is the imported mapping spreadsheet.  Here they hold
   exactly the values that step produces for the medical codes present in the
   repository's own fake_data sample, so the classification logic in script.sas
   runs against the real algorithm's code lists.
   -------------------------------------------------------------------------- */
%let OPIOID_ANY_CODE_RXNORM1 = "T40694", "F1111", "G9578", "F1123";
%let OPIOID_ANY_CODE_RXNORM2 = ' ';
%let STIM_ANY_CODE = "C9046", "F15220", "372862", "151612", "699449003";
%let DRUGSCREEN_CODE = ' ';
%let STIM_TX_CODE = "C9046", "372862", "151612";
%let STIM_NON_TX_UNSP_CODE = "F15220";
%let TX_METHYLPHENIDATE_CODE = "372862";
%let TX_DEXTROAMPHETAMINE_CODE = "151612";
%let TX_AMPHETAMINE_CODE = ' ';
%let TX_DEXMETHYLPHENIDATE_CODE = ' ';
%let TX_LISDEXAMFETAMINE_CODE = ' ';
%let TX_AMPHET_DEXTROAMPHET_CODE = ' ';
%let STIM_MISUSE_CODE = ' ';
%let MISUSE_METHYLPHENIDATE_CODE = ' ';
%let MISUSE_AMPHETAMINE_CODE = ' ';
%let STIM_ILLICIT_CODE = "699449003";
%let ILLICIT_COCAINE_CODE = ' ';
%let ILLICIT_METHAMPHETAMINE_CODE = "699449003";
%let ILLICIT_MDMA_CODE = ' ';
%let OPIOID_MISUSE_CODE = ' ';
%let OPIOID_ILLICIT_CODE = ' ';
%let OPIOID_NON_TX_UNSP_CODE = "T40694", "F1111", "F1123";

/* Per-patient roll-up and stimulant/opioid co-use derivation — the closing
   steps of the create_output_table macro in Stim_Opi_MedCodes.sas.

   After each medical record has been flagged (see t001), the algorithm collapses
   the flagged records to one row per patient with PROC SUMMARY NWAY, taking the
   MAX of each output variable, then derives STIM_OPIOID_COUSE = 1 when a patient
   has both non-therapeutic stimulant and non-therapeutic opioid involvement.

   PROC SUMMARY and the final DATA step are taken verbatim from the repository.
   The input here is a small set of already-flagged records; patient 012Y has two
   encounters (one stimulant, one opioid) so the per-patient roll-up and the
   co-use logic are both exercised. */

data output1;
  length ID $8 VisitType $10;
  input ID $ VisitType $ STIM_ANY_CODE STIM_ANY_NON_TX_CODE OPIOID_ANY_CODE OPIOID_ANY_NON_TX_CODE;
  datalines;
012Y IP 0 0 1 1
012Y IP 1 1 0 0
835T ED 1 1 0 0
456X ED-to-IP 0 0 1 1
787x ED 1 1 0 0
123X ED 1 0 0 0
;
run;

%let var = STIM_ANY_CODE STIM_ANY_NON_TX_CODE OPIOID_ANY_CODE OPIOID_ANY_NON_TX_CODE;

/*This code will generate a summary table of each unique ID and only keep the max value,i.e. either 1 or 0
of the output variables flagged*/
proc summary data = output1 nway;
  class ID VisitType;
  var &var;
  output out = example_results_file(drop=_:) max=;
run;

/*This code derives a variable for co-use of stimulants and opioids based on the output table*/
data final_table;
	length STIM_OPIOID_COUSE 8.; /*Initiating the stimulant, opioid co-use variable*/
	set example_results_file;
	if OPIOID_ANY_NON_TX_CODE = 1 and STIM_ANY_NON_TX_CODE =1
		then STIM_OPIOID_COUSE = 1;
			else STIM_OPIOID_COUSE =0;
run;

proc print data=final_table;
  var ID VisitType STIM_ANY_NON_TX_CODE OPIOID_ANY_NON_TX_CODE STIM_OPIOID_COUSE;
  title "Per-patient roll-up with stimulant / opioid co-use flag";
run;

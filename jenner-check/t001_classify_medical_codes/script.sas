/* Stimulant / opioid medical-code classification — the core DATA step of the
   create_output_table macro in Stim_Opi_MedCodes.sas.

   Each medical record (one code per row) is flagged against the mapping-derived
   code lists for stimulant use, opioid use, and the non-therapeutic sub-types,
   then the derived STIM_ANY_NON_TX_CODE / OPIOID_ANY_NON_TX_CODE roll-up flags
   are computed.  Logic and variable names are taken verbatim from the repository;
   the code lists are supplied by autoexec.sas, and the input is the repository's
   own preloaded_data example (Example 3 in Stim_Opi_MedCodes.sas). */

/* The repository's preloaded_data input file (Example 3) */
data fake_data1;
	length ID $8. VisitType $10. Code $20. CodeType $20.; /*Must specify  variable lengths*/
	input ID $ VisitType $ Code $ CodeType $20.;
	datalines;
		123X ED C9046 HCPCS
		456X ED-to-IP T40694 ICD-10-CM
		789Y IP F33.9 ICD-10-CM
		012Y IP F1111 ICD-10-CM
		254P ED-to-IP F12222 ICD-10-CM
		835T ED F15220 ICD-10-CM
		624X IP F18120 ICD-10-CM
		826P NA G9578 HCPCS
		426P OP Z915 ICD-10-CM
		264X IP F419 ICD-10-CM
		926P ED F419 ICD-10-CM
		012Y IP F1123 ICD-10-CM
		913Z OP 372862 RXNORM
		837w ED 151612 RXNORM
		787x ED 699449003 SNOMED
	;
run;

data output(compress=yes);
  set fake_data1;
  where not missing(Code);
run;

data output1(compress=yes);
 set output;
	array char[*] ID VisitType;
	do i = 1 to dim(char);
		char[i] = put(char[i], $char.);
	end;

    Code = strip(put(Code,100.));
	Code = compress(Code, '.');

	if Code in (&OPIOID_ANY_CODE_RXNORM1) or Code in (&OPIOID_ANY_CODE_RXNORM2)
		THEN OPIOID_ANY_CODE = 1;
			else OPIOID_ANY_CODE = 0;
	if Code in (&STIM_ANY_CODE)
		THEN STIM_ANY_CODE = 1;
			else STIM_ANY_CODE = 0;
	if Code in (&DRUGSCREEN_CODE)
		THEN DRUGSCREEN_CODE = 1;
			else DRUGSCREEN_CODE = 0;
	if Code in (&STIM_TX_CODE)
		THEN STIM_TX_CODE = 1;
			else STIM_TX_CODE = 0;
	if Code in (&STIM_NON_TX_UNSP_CODE)
		THEN STIM_NON_TX_UNSP_CODE = 1;
			else STIM_NON_TX_UNSP_CODE = 0;
	if Code in (&TX_METHYLPHENIDATE_CODE)
		THEN TX_METHYLPHENIDATE_CODE = 1;
			else TX_METHYLPHENIDATE_CODE = 0;
	if Code in (&TX_DEXTROAMPHETAMINE_CODE)
		THEN TX_DEXTROAMPHETAMINE_CODE = 1;
			else TX_DEXTROAMPHETAMINE_CODE = 0;
	if Code in (&TX_AMPHETAMINE_CODE)
		THEN TX_AMPHETAMINE_CODE = 1;
			else TX_AMPHETAMINE_CODE = 0;
	if Code in (&STIM_ILLICIT_CODE)
		THEN STIM_ILLICIT_CODE = 1;
			else STIM_ILLICIT_CODE = 0;
	if Code in (&ILLICIT_METHAMPHETAMINE_CODE)
		THEN ILLICIT_METHAMPHETAMINE_CODE = 1;
			else ILLICIT_METHAMPHETAMINE_CODE = 0;
	if Code in (&OPIOID_NON_TX_UNSP_CODE)
		THEN OPIOID_NON_TX_UNSP_CODE = 1;
			else OPIOID_NON_TX_UNSP_CODE = 0;

/* STIM_ANY_NON_TX_CODE logic */
    if STIM_NON_TX_UNSP_CODE = 1 or STIM_ILLICIT_CODE = 1 then do;
        STIM_ANY_NON_TX_CODE = 1;
    end;
    else do;
        STIM_ANY_NON_TX_CODE = 0;
    end;

 /* OPIOID_ANY_NON_TX_CODE logic */
    if OPIOID_NON_TX_UNSP_CODE = 1 then do;
        OPIOID_ANY_NON_TX_CODE = 1;
    end;
    else do;
        OPIOID_ANY_NON_TX_CODE = 0;
    end;
run;

proc print data=output1;
  var ID VisitType Code STIM_ANY_CODE OPIOID_ANY_CODE STIM_ANY_NON_TX_CODE OPIOID_ANY_NON_TX_CODE;
  title "Stimulant / opioid medical-code classification";
run;

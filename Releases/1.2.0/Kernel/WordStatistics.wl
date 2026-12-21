(* ::Package:: *)

(* ::Section:: *)
(*4. Word statistics*)


(* ::Subsection::Closed:: *)
(*Total articles trends*)


ArXivTrendArticles[cat_,int_:"Month"]:=
					ArXivTrendArticles[cat,int]=
					Block[{groupBy},
					groupBy=GroupBy[List@@@Normal@arXivIDsDated[cat,int],Last->First];
					Map[Length,groupBy]]


(* ::Subsection:: *)
(*Cleaning words new*)


(* ::Subsubsection:: *)
(*Cleaned - ID*)


(*maybe we should not delete punctuation, especially for distinguishing sentences?*)


textWords=Flatten[StringSplit[#,PunctuationCharacter]&/@StringSplit[#,Whitespace],1]&;


arXivTitlesTextWordsID[cat_]:=arXivTitlesTextWordsID[cat]=
		ParallelMap[ToLowerCase@textWords@#&,arXivTitlesID[cat]]


arXivTitlesTextWordsID[{cat_String,All}]:=arXivTitlesTextWordsID[{cat,All}]=
		ParallelMap[ToLowerCase@textWords@#&,arXivTitlesID[{cat,All}]]


arXivTitlesTextWordsID[idL:{_String..}]:=
	arXivTitlesTextWordsID[idL]=
		ParallelMap[ToLowerCase@textWords@#&,Map[ArXivTitles,idL]]


Options[arXivTitlesCleanID]={"Stopwords"->False,"Dollar"->True};


arXivTitlesCleanID[arg_,options:OptionsPattern[arXivTitlesCleanID]]:=
	arXivTitlesCleanID[arg,options(*"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]*)]=
	Which[
			OptionValue["Dollar"]&&OptionValue["Stopwords"],
			arXivTitlesTextWordsID[arg],
			OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteStopwords@#&,arXivTitlesTextWordsID[arg]],
			!OptionValue["Dollar"]&&OptionValue["Stopwords"],
			ParallelMap[DeleteCases[#,"$"]&,arXivTitlesTextWordsID[arg]],
			!OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteCases[DeleteStopwords@#,"$"]&,arXivTitlesTextWordsID[arg]]]


arXivAbstractsTextWordsID[cat_]:=arXivAbstractsTextWordsID[cat]=
		ParallelMap[ToLowerCase@textWords@#&,arXivAbstractsID[cat]]


arXivAbstractsTextWordsID[{cat_String,All}]:=arXivAbstractsTextWordsID[{cat,All}]=
		ParallelMap[ToLowerCase@textWords@#&,arXivAbstractsID[{cat,All}]]


arXivAbstractsTextWordsID[idL:{_String..}]:=
	arXivAbstractsTextWordsID[idL]=
		ParallelMap[ToLowerCase@textWords@#&,Map[ArXivAbstracts,idL]]


Options[arXivAbstractsCleanID]={"Stopwords"->False,"Dollar"->True};


arXivAbstractsCleanID[arg_,options:OptionsPattern[arXivAbstractsCleanID]]:=
	arXivAbstractsCleanID[arg,options(*"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]*)]=
	Which[
			OptionValue["Dollar"]&&OptionValue["Stopwords"],
			arXivAbstractsTextWordsID[arg],
			OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteStopwords@#&,arXivAbstractsTextWordsID[arg]],
			!OptionValue["Dollar"]&&OptionValue["Stopwords"],
			ParallelMap[DeleteCases[#,"$"]&,arXivAbstractsTextWordsID[arg]],
			!OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteCases[DeleteStopwords@#,"$"]&,arXivAbstractsTextWordsID[arg]]]


(* ::Subsubsection:: *)
(*Cleaned - dated*)


(* (really useful?)*)


(*arXivIDsDated[cat_,int_:"Month"]:=arXivIDsDated[cat,int]=ParallelMap[ArXivDatasetLookup["id",#]&,arXivDatasetDated[cat][int]]*)


(*arXivDateObjectsID=AssociationThread[ArXivDatasetLookup["id"],dateObjects];*)


Options[arXivTitlesCleanDated]={"Stopwords"->False,"Dollar"->False};
arXivTitlesCleanDated[cat_,int___:"Month",OptionsPattern[arXivTitlesCleanDated]]:=
			arXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
						Block[{groupBy},
							groupBy=GroupBy[List@@@Normal@arXivIDsDated[cat,int],Last->First];	
							AssociationThread[Keys[groupBy],	
								Map[Lookup[
									arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
											#]&,Values@groupBy]]]


Options[arXivAbstractsCleanDated]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsCleanDated[cat_,int___:"Month",OptionsPattern[arXivAbstractsCleanDated]]:=
			arXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
						Block[{groupBy},
							groupBy=GroupBy[List@@@Normal@arXivIDsDated[cat,int],Last->First];	
							AssociationThread[Keys[groupBy],	
								Map[Lookup[
									arXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
											#]&,Values@groupBy]]]


(*to compare with arXivTitlesCleanDated*)


(* ::Subsubsection:: *)
(*As option*)


Options[ArXivTitles]={"Cleaned"->False,"Dated"->False};


ArXivTitles[All,cat_,OptionsPattern[ArXivTitles]]:=
							Which[!OptionValue["Dated"]&&!OptionValue["Cleaned"],	
								ArXivTitles[All,cat],
								!OptionValue["Dated"]&&OptionValue["Cleaned"],
								arXivTitlesCleanID[cat,"Stopwords"->True,"Dollar"->True],
								OptionValue["Dated"]&&OptionValue["Cleaned"],
								arXivTitlesCleanDated[cat,"Month","Stopwords"->False,"Dollar"->False]]


Options[ArXivAbstracts]={"Cleaned"->False,"Dated"->False};


ArXivAbstracts[All,cat_,OptionsPattern[ArXivAbstracts]]:=
							Which[!OptionValue["Dated"]&&!OptionValue["Cleaned"],	
								ArXivAbstracts[All,cat],
								!OptionValue["Dated"]&&OptionValue["Cleaned"],
								arXivAbstractsCleanID[cat,"Stopwords"->True,"Dollar"->True],
								OptionValue["Dated"]&&OptionValue["Cleaned"],
								arXivAbstractsCleanDated[cat,"Month","Stopwords"->False,"Dollar"->False]]


(* ::Subsection:: *)
(*Single word counting*)


(*rigorous because cut off infinite*)


Options[arXivTitlesWordsTop]={"Stopwords"->False,"Dollar"->False};
arXivTitlesWordsTop[cat_,cut_Integer,OptionsPattern[arXivTitlesWordsTop]]:=
	arXivTitlesWordsTop[cat,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten@Values@arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],UpTo@cut]


Options[arXivAbstractsWordsTop]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsWordsTop[cat_,cut_Integer,OptionsPattern[arXivAbstractsWordsTop]]:=
	arXivAbstractsWordsTop[cat,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten@Values@arXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],UpTo@cut]


Options[ArXivTopTitles]={"Stopwords"->False,"Dollar"->False};


Options[ArXivTopAbstracts]={"Stopwords"->False,"Dollar"->False};


ArXivTopTitles[cat_,cut_Integer,OptionsPattern[ArXivTopTitles]]:=arXivTitlesWordsTop[cat,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


ArXivTopAbstracts[cat_,cut_Integer,OptionsPattern[ArXivTopAbstracts]]:=arXivAbstractsWordsTop[cat,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


Options[arXivTitlesWordID]={"Stopwords"->False,"Dollar"->False};
arXivTitlesWordID[cat_,word_String,OptionsPattern[arXivTitlesWordID]]:=
	arXivTitlesWordID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Association@Cases[
			Normal@arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
						HoldPattern[_String->_List?(MemberQ[#,word]&)]]
Options[arXivAbstractsWordID]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsWordID[cat_,word_String,OptionsPattern[arXivAbstractsWordID]]:=
	arXivAbstractsWordID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Association@Cases[
			Normal@arXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
						HoldPattern[_String->_List?(MemberQ[#,word]&)]]


Options[arXivTitlesWordDated]={"Stopwords"->False,"Dollar"->False};
arXivTitlesWordDated[cat_,word_String,OptionsPattern[arXivTitlesWordDated]]:=
	arXivTitlesWordDated[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Cases[#,_List?(MemberQ[#,word]&)]&,
			arXivTitlesCleanDated[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]
Options[arXivAbstractsWordDated]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsWordDated[cat_,word_String,OptionsPattern[arXivAbstractsWordDated]]:=
	arXivAbstractsWordDated[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Cases[#,_List?(MemberQ[#,word]&)]&,
			arXivAbstractsCleanDated[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]


Options[arXivTitlesWordTrend]={"Stopwords"->False,"Dollar"->False};

arXivTitlesWordTrend[cat_,cut_(*:\[Infinity]*),int_:"Month",OptionsPattern[arXivTitlesWordTrend]]:=
	arXivTitlesWordTrend[cat,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,
				arXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				]
arXivTitlesWordTrend[cat_,word_String,int_:"Month",OptionsPattern[arXivTitlesWordTrend]]:=
	arXivTitlesWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		(*<|word->*)Map[Lookup[#,word]&,
				arXivTitlesWordTrend[cat,\[Infinity],int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				](*|>*)
				
(*error below???*)
(*arXivTitlesWordTrend[cat_,word_Or(*error???*),int_:"Month",OptionsPattern[arXivTitlesWordTrend]]:=
	arXivTitlesWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Merge[Map[ArXivTitlesWordTrend[cat,#,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,List@@word],Total]*)


Options[arXivAbstractsWordTrend]={"Stopwords"->False,"Dollar"->False};

arXivAbstractsWordTrend[cat_,cut_(*:\[Infinity]*),int_:"Month",OptionsPattern[arXivAbstractsWordTrend]]:=
	arXivAbstractsWordTrend[cat,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,
				arXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				]
arXivAbstractsWordTrend[cat_,word_String,int_:"Month",OptionsPattern[arXivAbstractsWordTrend]]:=
	arXivAbstractsWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		(*<|word->*)Map[Lookup[#,word]&,
				arXivAbstractsWordTrend[cat,\[Infinity],int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				](*|>*)
				

(*error below???*)
(*arXivAbstractsWordTrend[cat_,word_Or,int_:"Month",OptionsPattern[arXivAbstractsWordTrend]]:=
	arXivAbstractsWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Merge[Map[arXivAbstractsWordTrend[cat,#,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,List@@word],Total]*)


(* ::Subsection:: *)
(*Neighbour words*)


(* ::Subsubsection::Closed:: *)
(*Titles*)


Options[arXivTitlesWordNeighboursID]={"Stopwords"->False,"Dollar"->False};

arXivTitlesWordNeighboursID[cat_,n_Integer:2,OptionsPattern[arXivTitlesWordNeighboursID]]:=
	arXivTitlesWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=Map[Partition[#,n,1]&,arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]];
			resultAsString=Map[StringRiffle,resultAsList,{2}]]
			
arXivTitlesWordNeighboursID[cat_,word_String,OptionsPattern[arXivTitlesWordNeighboursID]]:=
	arXivTitlesWordNeighboursID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{length},
			length=Length@StringSplit[word];
			Association@Cases[Normal@arXivTitlesWordNeighboursID[cat,length],HoldPattern[_String->_List?(MemberQ[#,word]&)]]]


Options[arXivTitlesWordNeighboursTop]={"Stopwords"->False,"Dollar"->False};
arXivTitlesWordNeighboursTop[cat_,n_Integer:2,cut_Integer:10000,OptionsPattern[arXivTitlesWordNeighboursTop]]:=
	arXivTitlesWordNeighboursTop[cat,n,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten[
					Values[arXivTitlesWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]],
										1],UpTo[cut]]


ArXivTopTitles[cat_,cut_Integer,n_Integer,OptionsPattern[ArXivTopTitles]]:=arXivTitlesWordNeighboursTop[cat,n,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


Options[arXivTitlesWordNeighboursDated]={"Stopwords"->False,"Dollar"->False};
arXivTitlesWordNeighboursDated[cat_,n_Integer:2,int_:"Month",OptionsPattern[arXivTitlesWordNeighboursDated]]:=
	arXivTitlesWordNeighboursDated[cat,n,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=Map[Partition[#,n,1]&,arXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],{2}];
			resultAsString=Map[StringRiffle,resultAsList,{3}]]
		


arXivTitlesWordNeighboursTrend[cat_,n_Integer:2,cut_Integer:10000,int_:"Month"]:=
	arXivTitlesWordNeighboursTrend[cat,n,int]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,
				arXivTitlesWordNeighboursDated[cat,n,int,"Stopwords"->False,"Dollar"->False]
				]
				
arXivTitlesWordNeighboursTrend[cat_,wordNeigh_String,int_:"Month"]:=
	arXivTitlesWordNeighboursTrend[cat,wordNeigh,int]=
		Block[{lengthNeigh},
				lengthNeigh=Length@StringSplit[wordNeigh];
				(*<|string->*)
					Map[Lookup[#,wordNeigh]&,arXivTitlesWordNeighboursTrend[cat,lengthNeigh,int]](*|>*)
				]
				
(*arXivTitlesWordNeighboursTrend[cat_,wordNeigh_Or,int_:"Month"]:=
	arXivTitlesWordNeighboursTrend[cat,wordNeigh,int]=
		Merge[Map[arXivTitlesWordNeighboursTrend[cat,#,int]&,List@@wordNeigh],Total]*)


(* ::Subsubsection::Closed:: *)
(*Abstracts*)


Options[arXivAbstractsWordNeighboursID]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsWordNeighboursID[cat_,n_Integer:2,OptionsPattern[arXivAbstractsWordNeighboursID]]:=
	arXivAbstractsWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=ParallelMap[Partition[#,n,1]&,arXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]];
			resultAsString=ParallelMap[StringRiffle,resultAsList,{2}]]
			
arXivAbstractsWordNeighboursID[cat_,word_String,OptionsPattern[arXivAbstractsWordNeighboursID]]:=
	arXivAbstractsWordNeighboursID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{length},
			length=Length@StringSplit[word];
			Association@Cases[Normal@arXivAbstractsWordNeighboursID[cat,length],HoldPattern[_String->_List?(MemberQ[#,word]&)]]]


Options[arXivAbstractsWordNeighboursTop]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsWordNeighboursTop[cat_,n_Integer:2,cut_Integer:10000,OptionsPattern[arXivAbstractsWordNeighboursTop]]:=
	arXivAbstractsWordNeighboursTop[cat,n,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten[Values[arXivAbstractsWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]],1],UpTo[cut]]


ArXivTopAbstracts[cat_,cut_Integer,n_Integer,OptionsPattern[ArXivTopAbstracts]]:=arXivAbstractsWordNeighboursTop[cat,n,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


Options[arXivAbstractsWordNeighboursDated]={"Stopwords"->False,"Dollar"->False};
arXivAbstractsWordNeighboursDated[cat_,n_Integer:2,int_:"Month",OptionsPattern[arXivAbstractsWordNeighboursDated]]:=
	arXivAbstractsWordNeighboursDated[cat,n,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=Map[Partition[#,n,1]&,arXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],{2}];
			resultAsString=Map[StringRiffle,resultAsList,{3}]]


Options[arXivAbstractsWordNeighboursTrend]={"Stopwords"->False,"Dollar"->False};

arXivAbstractsWordNeighboursTrend[cat_,n_Integer:2,cut_Integer:10000,int_:"Month",OptionsPattern[arXivAbstractsWordNeighboursTrend]]:=
	arXivAbstractsWordNeighboursTrend[cat,n,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,arXivAbstractsWordNeighboursDated[cat,n,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]

arXivAbstractsWordNeighboursTrend[cat_,string_String,cut_Integer:10000,int_:"Month",OptionsPattern[arXivAbstractsWordNeighboursTrend]]:=
	arXivAbstractsWordNeighboursTrend[cat,string,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{lengthNeigh},
				lengthNeigh=Length@StringSplit[string];
				(*<|string->*)
					Map[Lookup[#,string]&,arXivAbstractsWordNeighboursTrend[cat,lengthNeigh,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]](*|>*)
				]
				
(*arXivAbstractsWordNeighboursTrend[cat_,wordNeigh_Or,cut_:10000,int_:"Month",OptionsPattern[arXivAbstractsWordNeighboursTrend]]:=
	arXivAbstractsWordNeighboursTrend[cat,wordNeigh,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Merge[Map[arXivAbstractsWordNeighboursTrend[cat,#,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,List@@wordNeigh],Total]*)


(* ::Subsection:: *)
(*Combination words *)


(* ::Subsubsection::Closed:: *)
(*Titles combinations*)


Options[arXivTitlesWordCombinationID]={"Stopwords"->False,"Dollar"->False};
(*Options[arXivTitlesWordNeighCombinationID]={"Stopwords"->False,"Dollar"->False};
*)Options[arXivTitlesWordCombinationDated]={"Stopwords"->False,"Dollar"->False};
Options[arXivTitlesWordCombinationTrend]={"Stopwords"->False,"Dollar"->False};


(*arXivTitlesWordCombinationID[cat_,wordComb_And,OptionsPattern[arXivTitlesWordCombinationID]]:=
	arXivTitlesWordCombinationID[cat,wordComb,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[MemberQ[arg,#]&,List@@wordComb];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]*)


arXivTitlesWordCombinationID[cat_,wordAnd_And,OptionsPattern[arXivTitlesWordCombinationID]]:=
	arXivTitlesWordCombinationID[cat,wordAnd,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#]&,List@@wordAnd];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


arXivTitlesWordCombinationID[cat_,wordAndOr:And[___,PatternSequence[_Or..],___],OptionsPattern[arXivTitlesWordCombinationID]]:=
	(*arXivTitlesWordCombinationID[cat,wordAnd,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=*)
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[
	If[Head[#]===String,
		MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#],
		Or@@Map[If[Length[StringSplit[#]]==1,MemberQ[arg,#],MemberQ[StringRiffle/@Partition[arg,2,1],#]]&,(List@@#)]]
		&,List@@wordAndOr];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


arXivTitlesWordCombinationID[cat_,wordOr_Or,OptionsPattern[arXivTitlesWordCombinationID]]:=
	arXivTitlesWordCombinationID[cat,wordOr,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=Or@@Map[MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#]&,List@@wordOr];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


arXivTitlesWordCombinationID[cat_,wordXor_Xor,OptionsPattern[arXivTitlesWordCombinationID]]:=
	arXivTitlesWordCombinationID[cat,wordXor,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=Xor@@Map[MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#]&,List@@wordXor];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


arXivTitlesWordCombinationDated[cat_,wordComb_,int_:"Month",OptionsPattern[arXivTitlesWordCombinationDated]]:=
	arXivTitlesWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=Apply[Head[wordComb],Map[MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#]&,List@@wordComb]];
		AssociationThread[Keys@cleanA,
		Map[Cases[#,_?(mq[#]&)]&,Values@cleanA]]]


arXivTitlesWordCombinationDated[cat_,wordAndOr:And[___,PatternSequence[_Or..],___],int_:"Month",OptionsPattern[arXivTitlesWordCombinationDated]]:=
	(*arXivTitlesWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=*)
		Block[{cleanA,mq},
		cleanA=arXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[
	If[Head[#]===String,
		MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#],
		Or@@Map[If[Length[StringSplit[#]]==1,MemberQ[arg,#],MemberQ[StringRiffle/@Partition[arg,2,1],#]]&,(List@@#)]]
		&,List@@wordAndOr];
		AssociationThread[Keys@cleanA,
		Map[Cases[#,_?(mq[#]&)]&,Values@cleanA]]]


arXivTitlesWordCombinationTrend[cat_,wordComb_,int_:"Month",OptionsPattern[arXivTitlesWordCombinationTrend]]:=
	arXivTitlesWordCombinationTrend[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		 Map[Length,arXivTitlesWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]


(* ::Subsubsection::Closed:: *)
(*Abstracts combinations*)


Options[arXivAbstractsWordCombinationID]={"Stopwords"->False,"Dollar"->False};
(*Options[arXivAbstractsWordNeighCombinationID]={"Stopwords"->False,"Dollar"->False};
*)Options[arXivAbstractsWordCombinationDated]={"Stopwords"->False,"Dollar"->False};
Options[arXivAbstractsWordCombinationTrend]={"Stopwords"->False,"Dollar"->False};


arXivAbstractsWordCombinationID[cat_,wordComb_,OptionsPattern[arXivAbstractsWordCombinationID]]:=
	arXivAbstractsWordCombinationID[cat,wordComb,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=Apply[Head[wordComb],Map[MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#]&,List@@wordComb]];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


arXivAbstractsWordCombinationID[cat_,wordAndOr:And[___,PatternSequence[_Or..],___],OptionsPattern[arXivTitlesWordCombinationID]]:=
	(*arXivTitlesWordCombinationID[cat,wordAndOr,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=*)
		Block[{cleanA,mq},
		cleanA=arXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[
	If[Head[#]===String,
		MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#],
		Or@@Map[If[Length[StringSplit[#]]==1,MemberQ[arg,#],MemberQ[StringRiffle/@Partition[arg,2,1],#]]&,(List@@#)]]
		&,List@@wordAndOr];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


arXivAbstractsWordCombinationDated[cat_,wordComb_,int_:"Month",OptionsPattern[arXivAbstractsWordCombinationDated]]:=
	arXivAbstractsWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=arXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=Apply[Head[wordComb],Map[MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#]&,List@@wordComb]];
		AssociationThread[Keys@cleanA,
		Map[Cases[#,_?(mq[#]&)]&,Values@cleanA]]]


arXivAbstractsWordCombinationDated[cat_,wordAndOr:And[___,PatternSequence[_Or..],___],int_:"Month",OptionsPattern[arXivAbstractsWordCombinationDated]]:=
	(*arXivAbstractsWordCombinationDated[cat,wordAndOr,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=*)
		Block[{cleanA,mq},
		cleanA=arXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[
	If[Head[#]===String,
		MemberQ[If[Length[StringSplit[#]]==1,arg,StringRiffle/@Partition[arg,2,1]],#],
		Or@@Map[If[Length[StringSplit[#]]==1,MemberQ[arg,#],MemberQ[StringRiffle/@Partition[arg,2,1],#]]&,(List@@#)]]
		&,List@@wordAndOr];
		AssociationThread[Keys@cleanA,
		Map[Cases[#,_?(mq[#]&)]&,Values@cleanA]]]


arXivAbstractsWordCombinationTrend[cat_,wordComb_,int_:"Month",OptionsPattern[arXivAbstractsWordCombinationTrend]]:=
	arXivAbstractsWordCombinationTrend[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		 Map[Length,arXivAbstractsWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]


(*below to do*)


(*just fix a word or pair of words and look how frequently other words pair with them*)


(*ArXivAbstractsCombinationCount[cat_,cut_Integer,int_:"Month"]:=ArXivAbstractsCombinationCount[cat,cut,int]=
					Block[{keyCombs},
					keyCombs=Tuples[Keys@arXivAbstractsWordsTop[cat,cut,int],{2}];
					Map[ArXivAbstractsCombinationCount[cat,#,int]&,keyCombs]]*)


(*ArXivAbstractsCombinationsTop[cat_,cut_Integer,int_:"Month"]:=ArXivAbstractsCombinationsTop[cat,cut,int]=
					ReverseSort@Merge[Values@ArXivAbstractsCombinationCount[cat,cut,int],Total]*)


(* ::Subsection::Closed:: *)
(*ArXiv Logos*)


Options[ArXivLogosTitles]={"Dated"->False};


ArXivLogosTitles[word_,cat_,OptionsPattern[ArXivLogosTitles]]:=
							If[!OptionValue["Dated"],	
								If[Head[word]===String,
									If[Length[StringSplit[word]]==1,
										arXivTitlesWordID[cat,word],
										arXivTitlesWordNeighboursID[cat,word]],
									arXivTitlesWordCombinationID[cat,word]],
								If[Head[word]===String,
									If[Length[StringSplit[word]]==1,
										arXivTitlesWordDated[cat,word],
										arXivTitlesWordNeighboursDated[cat,word]],
									arXivTitlesWordCombinationDated[cat,word]]]


Options[ArXivLogosAbstracts]={"Dated"->False};


ArXivLogosAbstracts[word_,cat_,OptionsPattern[ArXivLogosAbstracts]]:=
							If[!OptionValue["Dated"],
								If[Head[word]===String,
									If[Length[StringSplit[word]]==1,
										arXivAbstractsWordID[cat,word],
										arXivAbstractsWordNeighboursID[cat,word]],
									arXivAbstractsWordCombinationID[cat,word]],
									If[Head[word]===String,
									If[Length[StringSplit[word]]==1,
										arXivAbstractsWordDated[cat,word],
										arXivAbstractsWordNeighboursDated[cat,word]],
									arXivAbstractsWordCombinationDated[cat,word]]]


(* ::Subsection::Closed:: *)
(*ArXivTrend*)


ArXivTrendTitles[word_,cat_,int_:"Month"]:=
								
								If[Head[word]===String,
									If[Length[StringSplit[word]]==1,
										arXivTitlesWordTrend[cat,word,int],
										arXivTitlesWordNeighboursTrend[cat,word,int]],
									arXivTitlesWordCombinationTrend[cat,word,int]]


ArXivTrendAbstracts[word_,cat_,int_:"Month"]:=
								
								If[Head[word]===String,
									If[Length[StringSplit[word]]==1,
										arXivAbstractsWordTrend[cat,word,int],
										arXivAbstractsWordNeighboursTrend[cat,word,10000,int]],
									arXivAbstractsWordCombinationTrend[cat,word,int]]


(* ::Subsection::Closed:: *)
(*ArXiv Plot*)


ArXivPlot[All,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[KeyMap[DateObject,ArXivTrendArticles[cat,"Month"]],options]


(*there is maybe issue with the division by ArXivTrendArticles in Merge*)


arXivPlotWordKernel[word_String,cat_,part_(*,int_:"Month",cut_Integer:1000*)]:=
	Block[{wordRank,wordTrend(*,int="Month"*)},
			wordRank=Length@StringSplit[word];
			wordTrend=Which[part==="Titles",
							If[wordRank==1,arXivTitlesWordTrend[cat,word(*,int*)],arXivTitlesWordNeighboursTrend[cat,word,"Month"]],
							part==="Abstracts",
							If[wordRank==1,arXivAbstractsWordTrend[cat,word(*,int*)],arXivAbstractsWordNeighboursTrend[cat,word,10000,"Month"]]];
			KeyMap[DateObject,DeleteMissing@
							Merge[{wordTrend,ArXivTrendArticles[cat,"Month"]},N@Divide[#[[1]],#[[2]]]&]
							]]
							
arXivPlotWordKernel[All,word_String,cat_,part_(*,int_:"Month",cut_Integer:1000*)]:=
	Block[{wordRank,wordTrend(*,int="Month"*)},
			wordRank=Length@StringSplit[word];
			wordTrend=Which[part==="Titles",
							If[wordRank==1,arXivTitlesWordTrend[cat,word(*,int*)],arXivTitlesWordNeighboursTrend[cat,word,"Month"]],
							part==="Abstracts",
							If[wordRank==1,arXivAbstractsWordTrend[cat,word(*,int*)],arXivAbstractsWordNeighboursTrend[cat,word,10000,"Month"]]];
			KeyMap[DateObject,DeleteMissing@
							wordTrend
							]]
							
(*the following to be extended to combinations of neighbour words*)							
							
arXivPlotWordKernel[wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,part_]:=
			Block[{combTrend},
			combTrend=Which[part==="Titles",
							arXivTitlesWordCombinationTrend[cat,wordComb],
							part==="Abstracts",
							arXivAbstractsWordCombinationTrend[cat,wordComb]];
			KeyMap[DateObject,DeleteMissing@
							Merge[{combTrend,ArXivTrendArticles[cat]},N@Divide[#[[1]],#[[2]]]&]
							]]
							
arXivPlotWordKernel[All,wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,part_]:=
			Block[{combTrend},
			combTrend=Which[part==="Titles",
							arXivTitlesWordCombinationTrend[cat,wordComb],
							part==="Abstracts",
							arXivAbstractsWordCombinationTrend[cat,wordComb]];
			KeyMap[DateObject,DeleteMissing@
							combTrend
							]]


ArXivPlot[word_String,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[#,cat,"Titles"]&,{word}],options]
ArXivPlotTitles[word_String,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[#,cat,"Titles"]&,{word}],options]
ArXivPlotAbstracts[word_String,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[#,cat,"Abstracts"]&,{word}],options]

														
																																										
ArXivPlot[wordL_List,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,"Titles"]&,wordL],options]
ArXivPlotTitles[wordL_List,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,"Titles"]&,wordL],options]
ArXivPlotAbstracts[wordL_List,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,"Abstracts"]&,wordL],options]

		
ArXivPlot[wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[wordComb,cat,"Titles"],options]
ArXivPlotTitles[wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[wordComb,cat,"Titles"],options]
ArXivPlotAbstracts[wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[wordComb,cat,"Abstracts"],options]

ArXivPlot[wordCombL:{_?(Head[#]===And||Head[#]===Or||Head[#]==Xor&)..},cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,"Titles"]&,wordCombL],options]
ArXivPlotTitles[wordCombL:{_?(Head[#]===And||Head[#]===Or||Head[#]==Xor&)..},cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,"Titles"]&,wordCombL],options]
ArXivPlotAbstracts[wordCombL:{_?(Head[#]===And||Head[#]===Or||Head[#]==Xor&)..},cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,"Abstracts"]&,wordCombL],options]
	


ArXivPlot[All,word_String,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[All,#,cat,"Titles"]&,{word}],options]
ArXivPlotTitles[All,word_String,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[All,#,cat,"Titles"]&,{word}],options]
ArXivPlotAbstracts[All,word_String,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[All,#,cat,"Abstracts"]&,{word}],options]
														
ArXivPlot[All,wordL_List,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,"Titles"]&,wordL],options]
ArXivPlotTitles[All,wordL_List,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,"Titles"]&,wordL],options]
ArXivPlotAbstracts[All,wordL_List,cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,"Abstracts"]&,wordL],options]
	
ArXivPlot[All,wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[All,wordComb,cat,"Titles"],options]
ArXivPlotTitles[All,wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[All,wordComb,cat,"Titles"],options]
ArXivPlotAbstracts[All,wordComb_?(Head[#]===And||Head[#]===Or||Head[#]===Xor&),cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[All,wordComb,cat,"Abstracts"],options]

ArXivPlot[All,wordCombL:{_?(Head[#]===And||Head[#]===Or||Head[#]==Xor&)..},cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,"Titles"]&,wordCombL],options]
ArXivPlotTitles[All,wordCombL:{_?(Head[#]===And||Head[#]===Or||Head[#]==Xor&)..},cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,"Titles"]&,wordCombL],options]
ArXivPlotAbstracts[All,wordCombL:{_?(Head[#]===And||Head[#]===Or||Head[#]==Xor&)..},cat_,options:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,"Abstracts"]&,wordCombL],options]



(* ::Subsection::Closed:: *)
(*Word citations*)


ArXivCitationsTitles[word_,cat_]:=
			ArXivCitationsTitles[word,cat]=
					Block[{ids,part},
							ids=Keys@If[Head[word]===String,
										If[Length@StringSplit[word]==1,
											arXivTitlesWordID[cat,word],
											arXivTitlesWordNeighboursID[cat,word]],
										arXivTitlesWordCombinationID[cat,word]];
							part=Partition[ids,UpTo[500]];
							Association[Rule@@@Partition[Flatten@Map[ArXivCitationsTotal,part],2]]]


ArXivCitationsAbstracts[word_,cat_]:=
			ArXivCitationsAbstracts[word,cat]=
					Block[{ids,part},
							ids=Keys@If[Head[word]===String,
										If[Length@StringSplit[word]==1,
											arXivAbstractsWordID[cat,word],
											arXivAbstractsWordNeighboursID[cat,word]],
										arXivAbstractsWordCombinationID[cat,word]];
							part=Partition[ids,UpTo[500]];
							Association[Rule@@@Partition[Flatten@Map[ArXivCitationsTotal,part],2]]]


(*ArXivTitlesWordCitationTrend[cat_,word_String,int_:"Month"]:=
		(*ArXivTitlesWordCitationTrend[cat,word,int]=*)
			Block[{list,mainsplit,res=500,numpart,listpart,mainalg,ass},
					list=Normal@arXivTitlesCleanDated[cat,int];
					mainsplit=Cases[list,HoldPattern[_->_?(MemberQ[#,word]&)]];
					numpart=Echo@Length[Partition[mainsplit,UpTo[res]]];
					listpart[n_]:=Which[n<numpart,Take[mainsplit,{(n-1)*res+1,n*res}],n==numpart,Drop[mainsplit,(n-1)*res]];
					ass[n_]:=AssociationThread[Sequence@@Reverse@Transpose[listpart[n]]];
					Flatten[Monitor[
					Table[DeleteCases[Normal@Merge[{ass[n],Association[Rule@@@QuietEcho@ArXivCitationsTotal[#[[2]]]]}&@
										Transpose@listpart[n],Identity],
										HoldPattern[_->{_String}]],
							{n,1,numpart}]
						,n],1]]*)

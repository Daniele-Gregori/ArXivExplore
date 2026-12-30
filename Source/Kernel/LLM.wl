(* ::Package:: *)

(* ::Section:: *)
(*6. LLM functionality*)


(* ::Subsection::Closed:: *)
(*Explain concept*)


Options[ArXivExplainConcept]=Join[{"LLMUse"->True},Options[LLMFunction]];


ArXivExplainConcept[concept_String,id_String,options:OptionsPattern[ArXivExplainConcept]]:=
	Block[{text},
		text=arXivTeXIntroductionSafe[id];
		If[OptionValue["LLMUse"],
		LLMFunction["Given this text: `1`, explain what is the concept: "<>concept,options][text],
		FindTextualAnswer[text,"What is "<>concept<>"?",3,{"Probability","HighlightedSentence"}]]]


ArXivExplainConcept[concept_String,idL_List,options:OptionsPattern[ArXivExplainConcept]]:=
	Block[{texts},(*
		arXivTeXIntroductionExtract[idL];*)
		texts=Normal@arXivTeXIntroductionList[idL];
		If[OptionValue["LLMUse"],
		LLMFunction["Given this list of texts: `1`, explain what is the concept: "<>concept,options][texts],
		Map[FindTextualAnswer[#,"What is "<>concept<>"?",3,{"Probability","HighlightedSentence"}]&,Flatten@Values@texts]]]


(*add another parameter or option limiting the number of articles and choosing them by citations*)


(* ::Subsection::Closed:: *)
(*Explain Author*)


Options[arXivExplainAuthorBlock]=Join[{"Introductions"->False},Options[LLMFunction]];


Options[ArXivExplainAuthor]=Join[{"Introductions"->False},Options[LLMFunction]];


arXivExplainAuthorBlock[name_,mapauth_,authorL___,catL___,options:OptionsPattern[arXivExplainAuthorBlock]]:=
	Block[{articles,intros,summaries,titles,abstracts,summariescomplete,optionsLLM},
		(*articles=Flatten@mapauth;*)
		articles=Keys@Sort@Association@Map[#->Lookup[ArXivDates[All],#]&,Flatten@mapauth];
		titles=Map[ArXivTitles,articles];
		abstracts=Map[ArXivAbstracts,articles];
		optionsLLM=Sequence@@FilterRules[Join[{},{options}],Options[LLMSynthesize]];
		If[OptionValue["Introductions"],(*
			arXivTeXIntroductionExtract[articles];*)
			intros=arXivTeXIntroductionList[articles];
			summaries=Flatten@Values@Map[TextSummarize,intros];
			summariescomplete=MapThread["Article: "<>#1<>";\n"<>"Title: "<>#2<>";\n"<>"Abstract: "<>#3<>";\n"<>"Summary:\n"<>#4&,{articles,titles,abstracts,summaries}];
			LLMFunction["Given the article titles, abstracts and summaries `1`, create a report of the work of their author, "<>name,optionsLLM][summariescomplete],
			
			summariescomplete=MapThread["Article: "<>#1<>";\n"<>"Title: "<>#2<>";\n"<>"Abstract: "<>#3<>";\n"&,{articles,titles,abstracts}];
			LLMFunction["Given the article titles and abstracts `1`, create a report of the work of their author, "<>name,optionsLLM][summariescomplete]
			]
			]


ArXivExplainAuthor[authorL_List,catL_List,options:OptionsPattern[ArXivExplainAuthor]]:=
	arXivExplainAuthorBlock[First@TakeLargestBy[authorL,StringLength,1],
							MapThread[Values[ArXivAuthorArticles[#1,#2]]&,{authorL,catL}],
							authorL,catL,
							options]


ArXivExplainAuthor[authorL_List,cat___,options:OptionsPattern[ArXivExplainAuthor]]:=
	arXivExplainAuthorBlock[First@TakeLargestBy[authorL,StringLength,1],
							Map[Values[ArXivAuthorArticles[#1,cat]]&,authorL],
							authorL,cat,
							options]


ArXivExplainAuthor[author_String,options:OptionsPattern[ArXivExplainAuthor]]:=
	ArXivExplainAuthor[{author},options]
ArXivExplainAuthor[author_String,cat_,options:OptionsPattern[ArXivExplainAuthor]]:=
	ArXivExplainAuthor[{author},{cat},options]


ArXivExplainAuthor[author_Entity,options:OptionsPattern[ArXivExplainAuthor]]:=
	arXivExplainAuthorBlock[First@TakeLargestBy[author["Names"],StringLength,1],
							author["Articles"],
							options]

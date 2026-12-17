(* ::Package:: *)

(* ::Section:: *)
(*2.1 Scraping TeX*)


(* ::Subsection:: *)
(*T EX source files *)


(* ::Subsubsection::Closed:: *)
(*T EX import*)


linksTeXFunc[id_]:="https://arxiv.org/e-print/"<>id
importTeX[id_]:=Import[linksTeXFunc[id],"Text"]
importTeXDoc[id_]:=StringCases[importTeX[id],"\\begin{document}"~~__~~"\\end{document}"][[1]]


arXivTeX[id_]:=If[
						StringTake[importTeX[id],4]==="%PDF", Failure["PDF",<|"Message"->"No TeX source available, only PDF."|>],
								If[Head[Import[linksTeXFunc[id]]]=!=List,
								importTeX[id],
										Sow@Cases[Import[linksTeXFunc[id],"TAR"],
											_String?(StringEndsQ[#,".tex"]&)];Failure["TAR",<|"Message"->"The TeX source is divided in multiple files (inside in a TAR file). Use Reap to show them."|>]]]
(*in case the head of default import is string, we have a TAR file with many tex files inside,
but it is not clear to me how to access the tex files in that zipped folder through the API*)
(*if StringTake[#,4]==%PDF there is not TeX!!*)





ArXivTeXPreamble[id_]:=
  First@StringSplit[
	StringJoin@@DeleteCases[
		Map[StringDelete[
			StringJoin["\\documentclass",#],
						"\\documentclass"~~RegularExpression["(?i)[a-z]|\\d"]~~__]&,
						StringSplit[importTeX[id],"\\documentclass"]],""],
							"\\begin{document}"]




(* ::Subsubsection::Closed:: *)
(*T EX partition*)


sectionsTeX[id_]:=(*to improve, it does not always work*)StringSplit[importTeX[id],"\\section"]


ArXivTeXDocument[id_]:=importTeXDoc[id]


ArXivTeXSections[id_]:=(*to improve, it does not always work*)StringSplit[importTeXDoc[id],"\\section"]


sectionsTeXDoc[id_]:=ArXivExtractSections[id]


sectionsNone[id_]:=Block[{tex,texDoc},
texDoc=Enclose@ConfirmQuiet[importTeXDoc[id],Part::partw];

tex=If[!FailureQ[texDoc],texDoc,importTeX[id]];

StringSplit[tex,{"\\end{abstract}","\\begin{thebibliography}"}]]


(* ::Input:: *)
(**)


(*for debugging:*)
(*splitTeX20[id_]:=StringPartition[#,Floor[StringLength[#]/20]]&@importTeX[id]
splitTeX50[id_]:=StringPartition[#,Floor[StringLength[#]/50]]&@importTeX[id]
splitTeX[id_,length_]:=StringPartition[#,length]&@importTeX[id]*)


(* ::Subsection:: *)
(*Introduction extraction*)


(* ::Subsubsection::Closed:: *)
(*Introduction main*)


(*about 10% success, can improve*)


(* ::Input::Initialization:: *)
ArXivTeXIntroduction[id_]:=ArXivTeXIntroduction[id]=(*to improve, it does not always work*)
Block[{
tex,texSource,texDoc,
sections,sectionsAlternative,sectionNone,
casesIntro,casesIntroAlter(*obsolete*),
ifSplitF,
tryCases,trySecond},

texSource=If[!FailureQ[arXivTeX[id]],arXivTeX[id],arXivTeX[id];importTeX[id]];

texDoc=Enclose@ConfirmQuiet[importTeXDoc[id],Part::partw];

tex=If[!FailureQ[texDoc],texDoc,texSource];
(*
texUncomm=importTeXDocUncomm[id];*)
(*
EchoFunction["string length tex doc: ",StringLength[texDoc]];*)

sections=StringSplit[tex,"\\section"];
(*having a tex structured in section is not always the case*)

(*other separators: *)
sectionsAlternative=StringSplit[tex,{(*"\\emph",*)"\\sxn",(*"\\textbf",*)"\\newsec"}];

 (*no separators, only bibliography: *)
sectionNone=StringSplit[tex,{"\\end{abstract}","\\begin{thebibliography}"}];


casesIntro=
{"{Introduction}"~~__,"{Introduction.}"~~__,"{\\bf Introduction}"~~__,"{\\bf Introduction.}"~~__,"{\\label{"~~__~~"}"<>"Introduction}"~~__,"{\\label{"~~__~~"}"~~Whitespace..~~"Introduction}"~~__,
"{Introduction"~~__~~"\\label{"~~__~~"}}"~~__,

"{Summary}"~~__};

casesIntroAlter=casesIntro;

tryCases=
Flatten@
DeleteCases[
If[Echo[Length[sections],"length sections"]>1,
StringCases[sections,casesIntro],
If[Echo[Length[sectionsAlternative],"length sections alternative"]>1,
	StringCases[sectionsAlternative,casesIntroAlter],{sectionNone[[2]]}]
	]
	,{}];

trySecond=
If[Length[sections]>1,
sections[[2]],
If[Length[sectionsAlternative]>1,
	sectionsAlternative[[2]],tex]
	];

If[Echo[Length[tryCases],"length cases"]>=1,tryCases[[1]],trySecond]

	]//QuietEcho


(* ::Subsubsection::Closed:: *)
(*Introduction list & cleaned*)


(*arXivTeXIntroductionList[idL_List,thresh_:50000]:=Association@Cases[Map[Pause[1];(#->StringTake[ArXivTeXIntroduction[#],UpTo[thresh]])&,idL],HoldPattern[_->_String]]*)


arXivTeXIntroductionExtract[idL_List]:=
	arXivTeXIntroductionExtract[idL]=
	Block[{nb},
		nb=CreateDocument[
			Table[
				Cell[BoxData@ToBoxes[
					With[{id=i},
						Defer[
							Pause[3];
							TimeConstrained[ArXivTeXIntroduction[id],60];]
							]],"Input"]
						,{i,idL}],Visible->False];
		NotebookEvaluate@nb;]


arXivTeXIntroductionSafe[id_String]:=
	(If[Head[#]===String,#,"none"]&@ArXivTeXIntroduction[id])


arXivTeXIntroductionList[idL_List,thresh_:50000]:=
	arXivTeXIntroductionList[idL,thresh]=
	(arXivTeXIntroductionExtract[idL];Association@Map[
		(*Pause[1];*)
		(#->StringTake[
			(If[Head[#]===String,#,"none"]&@ArXivTeXIntroduction[#]),
						UpTo[thresh]])&,
					idL])


arXivTeXIntroductionList[idL_List]:=arXivTeXIntroductionList[idL,50000]


(*more options for better cleaning could be allowed*)


Options[arXivTeXIntroductionListClean]={"Stopwords"->True,"Dollar"->True};


arXivTeXIntroductionListClean[idL_List,thresh___:50000,OptionsPattern[arXivTeXIntroductionListClean]]:=
		Block[{introclean0},
		introclean0=ParallelMap[textWords@*ToLowerCase,arXivTeXIntroductionList[idL,thresh]];
		Which[
			OptionValue["Dollar"]&&OptionValue["Stopwords"],
			introclean0,
			OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteStopwords@#&,introclean0],
			!OptionValue["Dollar"]&&OptionValue["Stopwords"],
			ParallelMap[DeleteCases[#,"$"]&,introclean0],
			!OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteCases[DeleteStopwords@#,"$"]&,introclean0]]]


(*the following seems not used*)


(*arXivTeXIntroductionAuthor[author_Entity]:=Association@Cases[Map[Pause[1];(#->StringTake[arXivTeXIntroductionSafe[#],UpTo[50000]])&,ArXivAuthorArticles[author]],HoldPattern[_->_String]]*)


(*arXivTeXIntroductionAuthor[author_Entity,n_Integer,thresh_:50000]:=Association@Cases[Map[Pause[1];(#->StringTake[arXivTeXIntroductionSafe[#],UpTo[thresh]])&,RandomSample[ArXivAuthorArticles[author],UpTo[n]]],HoldPattern[_->_String]]*)


(* ::Subsection::Closed:: *)
(*Formulae extraction*)


(*can improve*)


arXivTeXBeginEnd[tex_String]:=Module[{listbeg,listend,indexes1},
listbeg=EchoFunction[Length]@StringPosition[tex,"\\begin"];
listend=EchoFunction[Length]@StringPosition[tex,"\\end"];
indexes1=Echo@Union[First/@listbeg,First/@listend];
Join[Table[
First@StringCases[
StringTake[StringDrop[tex,indexes1[[i]]],UpTo[Min[indexes1[[i]]+14,indexes1[[i+1]]]]],
Shortest["begin{"~~__~~"}"]|Shortest["end{"~~__~~"}"]],{i,Range[Length[indexes1]-1]}],{"end{document}"}]]


arXivTeXPartVisualize[texlist_List,keyword_String]:=
Association@DeleteCases[
MapIndexed[First[#2]->TabView@StringCases[#,Shortest["\\begin{"<>keyword<>"}"~~__~~"\\end{"<>keyword<>"}"]]&,texlist],
						HoldPattern[_Integer->TabView[{}]]]


ArXivTeXFormulae[id_String,eqword_String]:=
StringCases[ArXivTeXDocument[id],Shortest["\\begin{"<>eqword<>"}"~~__~~"\\end{"<>eqword<>"}"]]


ArXivTeXFormulae[id_String]:=
Association@DeleteCases[Join[
{"$"->StringCases[ArXivTeXDocument[id],Shortest["$"~~__~~"$"]]},
Table[
word->StringCases[ArXivTeXDocument[id],Shortest["\\begin{"<>word<>"}"~~__~~"\\end{"<>word<>"}"]],
	{word,{"equation","align","aligned","gather","equation*","align*","aligned*","gather*"}}],
{"\\be"->(*Rest@*)StringCases[ArXivTeXDocument[id],Shortest["\\be"~~Whitespace~~__~~"\\ee"]],
"\\bea"->StringCases[ArXivTeXDocument[id],Shortest["\\bea"~~Whitespace~~__~~"\\eea"]],
"\\ba"->StringCases[ArXivTeXDocument[id],Shortest["\\ba"~~Whitespace~~__~~"\\ea"]],
"\\["->StringCases[ArXivTeXDocument[id],Shortest["\\["~~Whitespace~~__~~"\\]"]]}],
HoldPattern[_String->{}]]

(* ::Package:: *)

(* ::Section:: *)
(*2.1 Scraping TeX*)


(* ::Subsection:: *)
(*T EX source files *)


(* ::Subsubsection:: *)
(*T EX import*)


arXivTeXLink[id_]:="https://arxiv.org/e-print/"<>id
importTeX[id_]:=importTeX[id]=Import[arXivTeXLink[id],"Text"]
importTeXDoc[id_]:=StringCases[importTeX[id],"\\begin{document}"~~__~~"\\end{document}"][[1]]


importTARFileNames[id_String] :=
	Quiet@Check[Import[arXivTeXLink[id], {"TAR", "FileNames"}], $Failed]


(* ::Subsubsection:: *)
(*Multi-file sources*)


(*download and extract the e-print archive; returns an association file name -> content,
or $Failed when the e-print is not an extractable archive*)
importTeXMembers[id_String] :=
	Module[{tmp, dir, extracted, texFiles},
			tmp = Quiet@Check[
				URLDownload[arXivTeXLink[id],
					FileNameJoin[{$TemporaryDirectory, "arxiv-eprint-" <> StringReplace[id, "/" -> "_"]}]],
				$Failed];
			If[tmp === $Failed,
				$Failed,
				dir = FileNameJoin[{$TemporaryDirectory, "arxiv-eprint-extract-" <> StringReplace[id, "/" -> "_"]}];
				Quiet@DeleteDirectory[dir, DeleteContents -> True];
				extracted = Quiet@Check[ExtractArchive[tmp, dir], $Failed];
				If[!ListQ[extracted],
					$Failed,
					texFiles = FileNames["*.tex", dir, Infinity];
					(*single-file gzip sources extract to one file without a .tex extension*)
					If[texFiles === {},
						texFiles = Select[FileNames["*", dir, Infinity], !DirectoryQ[#] &]];
					Association@Map[
						FileNameTake[#] -> Quiet@Check[Import[#, "Text"], ""] &,
						texFiles]
				]
			]
		]


(*inline \input{name} and \include{name} directives whose target is among the members*)
memberContent[members_Association, name_String] :=
	Lookup[members, FileNameTake[name],
		Lookup[members, FileNameTake[name] <> ".tex", Missing["NotFound"]]];


inlineTeXInputs[main_String, members_Association] :=
	FixedPoint[
		StringReplace[#,
			{
				("\\input{" ~~ name : Except["}"] .. ~~ "}") :>
					With[{content = memberContent[members, name]},
						If[MissingQ[content], "\\input{" <> name <> "}", content]],
				("\\include{" ~~ name : Except["}"] .. ~~ "}") :>
					With[{content = memberContent[members, name]},
						If[MissingQ[content], "\\include{" <> name <> "}", content]]
			}] &,
		main,
		3];


(*assemble a single TeX source string from the members of a multi-file archive:
start from the main file and inline the other members it references*)
assembleTeXSource[members_Association] :=
	Module[{main},
		main = SelectFirst[Values[members], StringContainsQ[#, "\\begin{document}"] &,
			SelectFirst[Values[members], StringContainsQ[#, "\\documentclass"] &,
				First@MaximalBy[Values[members], StringLength]]];
		inlineTeXInputs[main, members]
	];


(* ::Subsubsection:: *)
(*Unified source access*)


(*the complete TeX source of an article as a single string:
plain sources directly, archives extracted and assembled; Failure only for PDF-only articles*)
texSource[id_String] :=
	With[{tarFiles = importTARFileNames[id]},
			Which[
				ListQ[tarFiles],
					With[{members = importTeXMembers[id]},
						If[AssociationQ[members] && members =!= <||>,
							assembleTeXSource[members],
							Failure["TAR", <|
								"MessageTemplate" -> "The TeX source of `1` is a TAR archive that could not be extracted.",
								"MessageParameters" -> {id},
								"Files" -> Select[tarFiles, StringEndsQ[#, ".tex"] &]
							|>]
						]
					],
				StringStartsQ[importTeX[id], "%PDF"],
					Failure["PDF", <|"MessageTemplate" -> "No TeX source available for `1`, only PDF.", "MessageParameters" -> {id}|>],
				True,
					importTeX[id]
			]
		];


arXivTeX[id_String] := texSource[id];


importTeXDocument[id_String] :=
	With[{source = texSource[id]},
		If[FailureQ[source],
			source,
			First[
				StringCases[source, "\\begin{document}" ~~ __ ~~ "\\end{document}"],
				Failure["NoDocument", <|"MessageTemplate" -> "No \\begin{document}...\\end{document} found in the TeX source of `1`.", "MessageParameters" -> {id}|>]
			]
		]
	];


(*document body if present, otherwise the whole source (plain-TeX articles)*)
texBody[id_String] :=
	With[{document = importTeXDocument[id]},
		If[!FailureQ[document],
			document,
			With[{source = texSource[id]},
				If[!StringQ[source],Return@source];
				Which[StringStartsQ[source, "%!PS-Adobe"](*PS may be extracted from TAR*),
					Return@Failure["PS", <|"MessageTemplate" -> "No TeX source available for `1`, only PS.", "MessageParameters" -> {id}|>]
					
				];
				If[StringQ[source], source, importTeX[id]]
			]
		]
	];


(* ::Subsubsection:: *)
(*Document, preamble and sections*)


ArXivTeXDocument[id_String] := importTeXDocument[id];


ArXivTeXPreamble[id_String] :=
	With[{source = texSource[id]},
		First@StringSplit[
			StringJoin @@ DeleteCases[
				Map[
					StringDelete[
						StringJoin["\\documentclass", #],
						"\\documentclass" ~~ RegularExpression["(?i)[a-z]|\\d"] ~~ __] &,
					StringSplit[If[StringQ[source], source, importTeX[id]], "\\documentclass"]],
				""],
			"\\begin{document}"]
	];


(*split a TeX string at its section markers, LaTeX or plain-TeX*)
texSectionsFromString[tex_String] :=
	Which[
		StringContainsQ[tex, "\\section"], StringSplit[tex, "\\section"],
		StringContainsQ[tex, "\\newsec" | "\\sxn"], StringSplit[tex, {"\\newsec", "\\sxn"}],
		True, {tex}
	];


texSectionsFromString[fail_Failure]:=fail


ArXivTeXSections[id_String] := texSectionsFromString[texBody[id]];


(* ::Subsection:: *)
(*Introduction extraction*)


$introductionPatterns = {
	"{Introduction}" ~~ __,
	"{Introduction.}" ~~ __,
	"{\\bf Introduction}" ~~ __,
	"{\\bf Introduction.}" ~~ __,
	"{\\label{" ~~ __ ~~ "}" <> "Introduction}" ~~ __,
	"{\\label{" ~~ __ ~~ "}" ~~ Whitespace .. ~~ "Introduction}" ~~ __,
	"{Introduction" ~~ __ ~~ "\\label{" ~~ __ ~~ "}}" ~~ __,
	"{Summary}" ~~ __
};


ArXivTeXIntroduction[id_String] := 
Module[{members, memberIntro, tex, sections, sectionsNone, candidates},

		(*multi-file sources often have a dedicated introduction file: use it directly*)
		members = If[ListQ[importTARFileNames[id]], importTeXMembers[id], $Failed];
		memberIntro = If[AssociationQ[members],
			SelectFirst[Keys[members], StringContainsQ[ToLowerCase[#], "intro"] &, Missing[]],
			Missing[]];

		If[!MissingQ[memberIntro] && StringLength[Lookup[members, memberIntro, ""]] > 200,
			members[memberIntro],

			tex = texBody[id];
			If[!StringQ[tex],
				tex,
				sections = texSectionsFromString[tex];
				sectionsNone = StringSplit[tex, {"\\end{abstract}", "\\begin{thebibliography}"}];

				candidates = Flatten@DeleteCases[
					Which[
						Length[sections] > 1, StringCases[sections, $introductionPatterns],
						Length[sectionsNone] > 1, {sectionsNone[[2]]},
						True, {}
					],
					{}];

				Which[
					Length[candidates] >= 1, First[candidates],
					Length[sections] > 1, sections[[2]],
					True, tex
				]
			]
		]
	];


(* ::Subsubsection:: *)
(*Introduction lists*)


Options[arXivTeXIntroductionExtract] = {"RateLimit" -> 3, "TimeConstraint" -> 60};


arXivTeXIntroductionExtract[idL_List, OptionsPattern[]] :=
	Scan[
		(
			Pause[OptionValue["RateLimit"]];
			TimeConstrained[ArXivTeXIntroduction[#], OptionValue["TimeConstraint"]];
		) &,
		idL
	];


(*arXivTeXIntroductionExtract[idL_List]:=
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
		NotebookEvaluate@nb;]*)


arXivTeXIntroductionSafe[id_String] :=
	With[{intro = ArXivTeXIntroduction[id]},
		If[StringQ[intro], intro, "none"]
	];


Options[arXivTeXIntroductionList] = Options[arXivTeXIntroductionExtract];


arXivTeXIntroductionList[idL_List, thresh_Integer : 50000, opts : OptionsPattern[]]:=
	arXivTeXIntroductionList[idL,thresh]=
	(
			arXivTeXIntroductionExtract[idL, opts];
			Association@Map[
				# -> StringTake[arXivTeXIntroductionSafe[#], UpTo[thresh]] &,
				idL]
		)


Options[arXivTeXIntroductionListClean] = Join[
	{"Stopwords" -> True, "Dollar" -> True, "Parallelization" -> False},
	Options[arXivTeXIntroductionList]
];


(*arXivTeXIntroductionListClean[idL_List, thresh_Integer : 50000, opts : OptionsPattern[]] :=
	cleanWordLists[
		mapParallel[
			TextWords@*ToLowerCase,
			arXivTeXIntroductionList[idL, thresh, filteredOptions[arXivTeXIntroductionList, opts]],
			OptionValue["Parallelization"]],
		OptionValue["Stopwords"], OptionValue["Dollar"], OptionValue["Parallelization"]
	];*)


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


(* ::Subsection:: *)
(*Formulae extraction*)


$formulaEnvironments = {
	"equation", "align", "aligned", "gather", "equation*", "align*", "aligned*", "gather*",
	"eqnarray", "eqnarray*"
};


texFormulaeFromString[tex_String, environment_String] :=
	StringCases[tex, Shortest["\\begin{" <> environment <> "}" ~~ __ ~~ "\\end{" <> environment <> "}"]];


texFormulaeFromString[fail_Failure,___]:=fail


(*harvmac plain-TeX equations, \eqn\name{body}: the body may contain nested braces,
which string patterns cannot match, so the closing brace is found by counting depth*)
texEqnFormulae[tex_String] :=
	Module[{chars = Characters[tex], extract},
		extract[start_] :=
			Module[{i = start, n = Length[chars], depth},
				(*skip other macros sharing the prefix, like \eqno or \eqnalign*)
				If[start <= n && StringMatchQ[chars[[start]], LetterCharacter], Return[Nothing, Module]];
				(*move to the first opening brace after \eqn*)
				While[i <= n && chars[[i]] =!= "{", i++];
				If[i > n, Nothing,
					depth = 1; i++;
					While[i <= n && depth > 0,
						Which[chars[[i]] === "{", depth++, chars[[i]] === "}", depth--];
						i++];
					StringJoin@chars[[start ;; i - 1]]
				]
			];
		Map[extract[#[[2]] + 1] &, StringPosition[tex, "\\eqn"]]
	];


texFormulaeFromString[tex_String] :=
	Module[{displayMath, inlineScan},
		(*extract $$ ... $$ first and remove it before scanning single-$ pairs,
		so display and inline math no longer overlap (they did in 1.1/1.2)*)
		displayMath = StringCases[tex, Shortest["$$" ~~ Except["$"] .. ~~ "$$"]];
		inlineScan = StringReplace[tex, Shortest["$$" ~~ Except["$"] .. ~~ "$$"] -> " "];
		Association@DeleteCases[
			Join[
				{
					"$$" -> displayMath,
					"$" -> StringCases[inlineScan, Shortest["$" ~~ Except["$"] .. ~~ "$"]]
				},
				Table[env -> texFormulaeFromString[tex, env], {env, $formulaEnvironments}],
				{
					"\\eqn" -> texEqnFormulae[tex],
					"\\be" -> StringCases[tex, Shortest["\\be" ~~ Whitespace ~~ __ ~~ "\\ee"]],
					"\\bea" -> StringCases[tex, Shortest["\\bea" ~~ Whitespace ~~ __ ~~ "\\eea"]],
					"\\ba" -> StringCases[tex, Shortest["\\ba" ~~ Whitespace ~~ __ ~~ "\\ea"]],
					"\\[" -> StringCases[tex, Shortest["\\[" ~~ Whitespace ~~ __ ~~ "\\]"]]
				}
			],
			HoldPattern[_String -> {}]
		]
	];


(*the single-environment form only reads \[LongDash] it would register partial coverage*)
ArXivTeXFormulae[id_String] :=
	texFormulaeFromString[texBody[id]];

ArXivTeXFormulae[id_String, environment_String] :=
	texFormulaeFromString[texBody[id], environment];

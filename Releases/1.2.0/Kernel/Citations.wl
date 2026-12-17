(* ::Package:: *)

(* ::Section:: *)
(*2.2 Scraping citations*)


(* ::Subsection:: *)
(*Citations*)


(* ::Subsubsection::Closed:: *)
(*Citations API*)


apiCitationsFull[articles_List,field_:"citationCount"]:=Block[{response,posnull,responseclean},(*AssociationThread[articles,*)
response=URLExecute[
HTTPRequest[
  "https://api.semanticscholar.org/graph/v1/paper/batch",
  <|
   "Method"->"POST",
   "Headers"->{"Content-Type"->"application/json"},
   "Query"->{"fields"->field(*"referenceCount,citationCount,title"*)},
   "Body"->ExportString[<|"ids"->Map[StringJoin["ARXIV:",#]&,articles]|>,"JSON"]
  |>],
"RawJSON"
];
responseclean=DeleteCases[Sow@response,Null];
posnull=Complement[Table[{i},{i,Length[articles]}],Position[response,<|"paperId"->_String,"citationCount"->_Integer|>]];
If[field=="citationCount",AssociationThread[Delete[articles,posnull],responseclean],response]](*]*)


apiCitationsIDs[articles_List]:=Block[{response},
response=URLExecute[
HTTPRequest[
  "https://api.semanticscholar.org/graph/v1/paper/batch",
  <|
   "Method"->"POST",
   "Headers"->{"Content-Type"->"application/json"},
   "Query"->{"fields"->"externalIds"},
   "Body"->ExportString[<|"ids"->articles|>,"JSON"]
  |>],
"RawJSON"
];
Map[Lookup[Lookup[#,"externalIds"],"ArXiv"]&,response]]


(* ::Subsubsection::Closed:: *)
(*ArXivCitations*)


ArXivCitationsTotal[articles_List,field_:"citationCount"]:=
		KeyValueMap[{#1,Lookup[#2,field]}&,
			Association@(*EchoFunction["missing data for id: ",Keys@Complement[Normal@apiCitationsFullGlob[articles],#]&]@*)
							DeleteCases[Normal@apiCitationsFull[articles,field],
										HoldPattern[_String->_Symbol]]]


ArXivCitationsTotal[id_String,field_:"citationCount"]:=
		ArXivCitationsTotal[{id},field]


ArXivCitations[id_String]:=ArXivCitations[id]=
DeleteMissing@apiCitationsIDs[Flatten@Map[Lookup[#,"paperId"]&,Pause[2];Lookup[apiCitationsFull[{id},"citations"],"citations"]]]


ArXivCitations[idL_List]:=ArXivCitations[idL]=Association@Map[#->ArXivCitations[#]&,idL]


ArXivCitationsAuthor[author_String,cat___]:=ArXivCitationsAuthor[author,cat]=Block[{part,list1,listc},
part=Partition[Flatten@Values@ArXivAuthorArticles[author,cat],UpTo[8]];
list1=Quiet@
Flatten[Sow@MapIndexed[Monitor[Table[((*Pause[3];*)(i->ArXivCitations[i])),{i,#}],ProgressIndicator[First[#2]/(Length[part])]]&,part],1];
listc=ReplaceAll[List@@@
	DeleteCases[list1,HoldPattern[_String->_DeleteMissing]],
		{s_String,l_List?(MemberQ[#,_Lookup]&)}:>{s,DeleteCases[l,_Lookup]}];
Flatten[Map[Thread[Table[#[[1]],Length[#[[2]]]]->#[[2]]]&,listc]]]
ArXivCitationsAuthor[authorL_List,cat___]:=Flatten@Map[ArXivCitationsAuthor[#,cat]&,authorL]
ArXivCitationsAuthor[authorL_List,catL_List]:=Flatten@MapThread[ArXivCitationsAuthor[#1,#2]&,{authorL,catL}]


ArXivCitationsAuthor[author_Entity]:=Block[{part,list1,listc},
part=Partition[ArXivAuthorArticles[author],UpTo[8]];
list1=Quiet@
Flatten[Sow@MapIndexed[Monitor[Table[((*Pause[3];*)(i->ArXivCitations[i])),{i,#}],ProgressIndicator[First[#2]/(Length[part])]]&,part],1];
listc=ReplaceAll[List@@@
	DeleteCases[list1,HoldPattern[_String->_DeleteMissing]],
		{s_String,l_List?(MemberQ[#,_Lookup]&)}:>{s,DeleteCases[l,_Lookup]}];
Flatten[Map[Thread[Table[#[[1]],Length[#[[2]]]]->#[[2]]]&,listc]]]


(* ::Subsubsection::Closed:: *)
(*ArXivCitationsGraph*)


Options[arXivGraphIterate]=Join[{"3D"->False},Options[Graph]];


arXivGraphIterate[id_List,n_Integer,options:OptionsPattern[arXivGraphIterate]]:=
Block[{rawGraphF,cleanF,rawGraphN,idN,jdN,vertexes,edges,vertStyle,optionsGraph},
rawGraphF[arg_]:=Quiet@Map[Thread,Normal@ArXivCitations[arg]];
cleanF[arg_]:=DeleteCases[DeleteCases[arg,HoldPattern[_String->_?(!MatchQ[#,_String]&)],2],{}];
rawGraphN[k_]:=Flatten@cleanF[rawGraphF[idN[k-1]]];
idN[0]=id;
idN[k_]:=Values[rawGraphN[k]];
jdN[k_]:=Keys[rawGraphN[k+1]];(*better to use keys because some values are deleted*)
vertexes=Union[Flatten@Join[Table[idN[k],{k,0,n}],Table[jdN[k],{k,0,n-1}]]](*if many edges are deleted these may be in vast excess*);
edges=Flatten@Join[Sequence@@Table[rawGraphN[k],{k,1,n}]];
vertStyle=Echo@Join[Thread[id->Hue[0]],Sequence@@Table[Thread[Complement[DeleteDuplicates@jdN[k],Sequence@@Table[DeleteDuplicates@jdN[l],{l,k-1,0,-1}]]->Hue[1/3*k/3]],{k,1,n-1}]];

optionsGraph=Sequence@@FilterRules[Join[{VertexStyle->vertStyle},{options}],Options[Graph]];
If[!OptionValue["3D"],
Graph[
vertexes,edges,optionsGraph],
Graph3D[
vertexes,edges,optionsGraph]]
]//QuietEcho


arXivGraphIterate[id_String,n_Integer,options:OptionsPattern[arXivGraphIterate]]:=
	arXivGraphIterate[{id},n,options]


Options[ArXivCitationsGraph]=Join[{"3D"->False},Options[Graph]];


ArXivCitationsGraph[id_,options:OptionsPattern[ArXivCitationsGraph]]:=
	arXivGraphIterate[id,1,options]


ArXivCitationsGraph[id_,n_Integer,options:OptionsPattern[ArXivCitationsGraph]]:=
	arXivGraphIterate[id,n,options]


(* ::Subsubsection::Closed:: *)
(*ArXivAuthorGraph*)


Options[ArXivAuthorGraph]=Join[{"3D"->False},Options[Graph]];


ArXivAuthorGraph[author_Entity,options:OptionsPattern[ArXivAuthorGraph]]:=
	ArXivCitationsGraph[ArXivAuthorArticles[author],options](*Graph[ArXivCitationsGraph[ArXivAuthorArticles[author]],options]*)(*//QuietEcho*)


ArXivAuthorGraph[author_String,cat___,options:OptionsPattern[Graph]]:=
	ArXivCitationsGraph[Flatten@Values@ArXivAuthorArticles[author,cat],options]
ArXivAuthorGraph[authorL_List,cat___,options:OptionsPattern[Graph]]:=
	ArXivCitationsGraph[Flatten@Values@ArXivAuthorArticles[authorL,cat],options]
ArXivAuthorGraph[authorL_List,catL_List,options:OptionsPattern[Graph]]:=
	ArXivCitationsGraph[Flatten@Values@ArXivAuthorArticles[authorL,catL],options]

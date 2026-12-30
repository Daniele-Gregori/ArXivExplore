(* ::Package:: *)

(* ::Section:: *)
(*1. ArXiv main dataset*)


(* ::Subsection:: *)
(*Dataset from Kaggle (optional)*)


(* ::Subsubsection::Closed:: *)
(*Dataset Kaggle download*)


(*only when new download from Kaggle is made:*)
(*you need a Kaggle account*)


(*dirDownload=FileNameJoin[{$HomeDirectory,"Downloads"}];*)


(*datasetFull=Block[{rawDbText,rawDb},
					rawDbText=Import[FileNameJoin[{dirDownload,"arxiv-metadata-oai-snapshot.json"}],"Text"]//EchoTiming;
					rawDb=StringJoin["{\"id\":",#]&/@StringSplit[rawDbText,"{\"id\":"]//EchoTiming;
					ParallelMap[Interpreter["JSON"],rawDb]//EchoTiming];*)	


(* ::Subsubsection::Closed:: *)
(*Kaggle delete duplicate articles*)


(*datasetDuplicateFree=Block[{ds,idFull,idsDuplicate,positionsDuplicates},
							ds=datasetFull;
							idFull=Map[Lookup[#,"id"]&,ds]//EchoFunction[Length]//EchoFunction[DuplicateFreeQ]//EchoTiming;
							idsDuplicate=Cases[Normal@ReverseSort@Counts[idFull],HoldPattern[_String->n_Integer/;n>=2]]//EchoTiming//Echo;
							positionsDuplicates=Position[ds,{"id"->#,__}]&/@Keys[idsDuplicate];
							Join[
								DeleteCases[ds,Apply[Alternatives,{"id"->#,__}&/@Keys[idsDuplicate]]],
								Part[ds,Flatten[Last/@positionsDuplicates]
								]
							]]//QuietEcho//EchoTiming;*)


(* ::Subsubsection::Closed:: *)
(*Kaggle dataset date ordered*)


(*dateObjects=Block[{assMonths},
					assMonths=<|"Jan"->1,"Feb"->2,"Mar"->3,"Apr"->4,"May"->5,"Jun"->6,"Jul"->7,"Aug"->8,"Sep"->9,"Oct"->10,"Nov"->11,"Dec"->12|>;
					Map[DateObject@Reverse@
					ToExpression@MapAt[
					assMonths[#]&,
							StringSplit[StringDrop[StringDrop[
										Lookup[First@Lookup[#,"versions"],"created"]
																,5],-12]],
										{2}]&,
												datasetDuplicateFree]]//EchoTiming;*)


(*datasetDateOrdered=Flatten[
						Values@KeySort@
								Merge[Rule@@@
											Transpose[{dateObjects,datasetDuplicateFree}],
									  Identity],
						   1];//EchoTiming*)


(*ArXivDataset[All]=datasetDateOrdered;*)


(*the following to round at the previous month*)


(*datasetDateOrderedCut[n_]:=
	datasetDateOrderedCut[n]=Flatten[
						Values@Drop[KeySort@
								Merge[Rule@@@
											Transpose[{dateObjects,datasetDuplicateFree}],
									  Identity],-n],
						   1]*)


(*Lookup[Last@datasetDateOrderedCut[9],"versions"];*)


(*ArXivDataset[All]=datasetDateOrderedCut[9];*)


(* ::Subsubsection::Closed:: *)
(*Export*)


(*partitionDataset=Partition[ArXivDataset[All],UpTo[Ceiling[Length[ArXivDataset[All]]/10]]];*)


(*dirDatabase=FileNameJoin[{StringDelete[NotebookDirectory[],"Kernel"~~_~~EndOfString],"Assets"}];*)


(*MapIndexed[
	Export[FileNameJoin[{dirDatabase,"arxiv-dataset"<>"-"<>dateDataset<>"-"<>ToString[#2[[1]]]<>".json"}],#]&,partitionDataset];*)


(* ::Subsection:: *)
(*Dataset cleaned import*)


(* ::Subsubsection::Closed:: *)
(*Dataset local import*)


(*dirDatabase=FileNameJoin[{StringDelete[NotebookDirectory[],"Kernel"~~_~~EndOfString],"Assets"}];*)


dirDatabase=Which[

				!developmentVersionQ,
				FileNameJoin[{$UserBasePacletsDirectory,"Repository","DanieleGregori__ArXivExplore-"<>versionPaclet,"Assets"}],
				
				developmentVersionQ&&$Notebooks,
				FileNameJoin[{ParentDirectory@DirectoryName[$InputFileName],"Assets"}]];


datasetLocal=
	Join@@Map[
		Import[FileNameJoin[{dirDatabase,"arxiv-dataset"<>"-"<>dateDataset<>"-"<>ToString[#]<>".json"}],"JSON"]&,Range[10]];


(*with format json it takes just a bit more than 1 minute*)


(*ArXivDataset[All]===datasetLocal*)


(* ::Subsubsection::Closed:: *)
(*Dataset WolframCloud import*)


(*CloudPut[datasetLocal,"ArXivDatabase/"<>"arxiv-database"(*<>"-"<>dateDataset*),Permissions->"Public"]*)


(*databaseGet=
	CloudGet["https://www.wolframcloud.com/obj/dangregori/ArXivDatabase/"<>"arxiv-database"(*<>"-"<>dateDataset*)]//EchoTiming;*)


(*partitionDataset=Partition[datasetLocal,UpTo[Ceiling[Length[datasetLocal]/5]]];*)


(*warning: according to the license, there can be a limit on the maximum size to put in the cloud;
then you may have to increase the number of partitions*)


(*MapIndexed[
	CloudPut[#,"ArXivDatabase/"<>"arxiv-database-"<>ToString[First[#2]],Permissions->"Public"]&,
				partitionDataset];*)


(*get5=
CloudGet["https://www.wolframcloud.com/obj/dangregori/ArXivDatabase/"<>"arxiv-database-"<>ToString[5]];*)


(*CloudPut[Drop[ArXivDataset[All],(*2617377*)Position[ArXivDataset[All],get5[[-1]]][[1,1]]],"ArXivDatabase/"<>"arxiv-database-"<>ToString[6],Permissions->"Public"];*)


(*databaseGet=
	Flatten[Join@Map[
			CloudGet["https://www.wolframcloud.com/obj/dangregori/ArXivDatabase/"<>"arxiv-database-"<>ToString[#]]&,
				Range[6]],1]//EchoTiming;*)


(*databaseGet===ArXivDataset[All]*)


(*databaseGet===datasetLocal*)


(* ::Subsubsection::Closed:: *)
(*Dataset setting*)


If[ 
   (datasetLocal=!=$Failed&&ValueQ[datasetLocal])(*//EchoFunction["local imp: ",#&]*),
   
    ArXivDataset[All]=datasetLocal,
    
    ArXivDataset[All]=
       Flatten[Join@Map[
			CloudGet["https://www.wolframcloud.com/obj/dangregori/ArXivDatabase/"<>"arxiv-database-"<>ToString[#]]&,
				Range[6]],1]
                //EchoFunction["cloud imp: ", (#=!=$Failed&&ValueQ[#])&]];


(*ArXivDataset[All]===databaseGet*)


(*Export[FileNameJoin[{dirDatabase,"arxiv-database"<>(*"-"<>dateDataset<>*)".json"}],ArXivDataset[All]]*)


(* ::Subsubsection::Closed:: *)
(*Dataset dates*)


(*dateObjects takes half the time*)


(*it can be redundant with arXivVersionsFirstDate later*)


dateStrings:=dateStrings=
			Block[{assMonths},
					assMonths=<|"Jan"->1,"Feb"->2,"Mar"->3,"Apr"->4,"May"->5,"Jun"->6,"Jul"->7,"Aug"->8,"Sep"->9,"Oct"->10,"Nov"->11,"Dec"->12|>;
					Map[Reverse@
					ToExpression@MapAt[
					assMonths[#]&,
							StringSplit[StringDrop[StringDrop[
										Lookup[First@Lookup[#,"versions"],"created"]
																,5],-12]],
										{2}]&,
												ArXivDataset[All]]];


(*(possibly redundant later)*)


dateObjects:=dateObjects=Map[DateObject,dateStrings];


datasetDateObjects[All]:=datasetDateObjects[All]=
	KeySort@Merge[Rule@@@Transpose[{dateObjects,ArXivDataset[All]}],Identity];
arXivDatasetDated[All]["Day"]:=datasetDateObjects[All];
arXivDatasetDated[All]["Month"]:=arXivDatasetDated[All]["Month"]=
	Map[Flatten[#,1]&,Merge[KeyValueMap[DateObject@Drop[First[#1],-1]->#2&,datasetDateObjects[All]],Identity]];
arXivDatasetDated[All]["Year"]:=arXivDatasetDated[All]["Year"]=
	Map[Flatten[#,1]&,Merge[KeyValueMap[DateObject@Drop[First[#1],-2]->#2&,datasetDateObjects[All]],Identity]];

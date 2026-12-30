(* ::Package:: *)

(* ::Section:: *)
(*2.2 Scraping citations*)


(* ::Subsection:: *)
(*Citations*)


(* ::Subsubsection:: *)
(*Citations API*)


(*citation data comes from the Semantic Scholar batch API: a failed request raises
a message and returns $Failed, instead of propagating raw symbols through the results*)
ArXivCitations::api = "The Semantic Scholar API request failed for `1` (`2`).";
ArXivCitations::max = "Only `2` of the articles citing `1` can be retrieved.";


semanticScholarRequest[body_Association, fields_String] :=
	Quiet@Check[
		URLExecute[
			HTTPRequest[
				"https://api.semanticscholar.org/graph/v1/paper/batch",
				<|
					"Method" -> "POST",
					"Headers" -> {"Content-Type" -> "application/json"},
					"Query" -> {"fields" -> fields},
					"Body" -> ExportString[body, "JSON"]
				|>
			],
			"RawJSON"
		],
		$Failed
	];


(*the public API is shared among all its users and most of the time answers
"Too Many Requests" (code 429): such a request is repeated before giving up*)
$apiAttempts = 15;
$apiRetryPause = 2;


semanticScholarBatch[body_Association, fields_String] :=
	Module[{response, attempt = 1},
		While[
			response = semanticScholarRequest[body, fields];
			MatchQ[response, KeyValuePattern["code" -> "429"]] && attempt < $apiAttempts,
			attempt++; Pause[$apiRetryPause]
		];
		response
	];


(*the reason of a failed request, as told by the API*)
apiError[response_Association] := First[DeleteMissing@Lookup[response, {"error", "message"}], "unexpected answer"];
apiError[_] := "no answer";


apiCitationsFull[articles_List, field_String : "citationCount"] :=
	With[{response = semanticScholarBatch[<|"ids" -> Map["ARXIV:" <> # &, articles]|>, field]},
		Which[
			!ListQ[response],
				Message[ArXivCitations::api, Short[articles], apiError[response]]; $Failed,
			field === "citationCount",
				(*keep only the articles with a valid citation count*)
				Association@MapThread[
					If[MatchQ[#2, KeyValuePattern["citationCount" -> _Integer]], #1 -> #2, Nothing] &,
					{articles, response}
				],
			True,
				response
		]
	];


(* ::Subsubsection:: *)
(*ArXivCitationsTotal*)


ArXivCitationsTotal[articles_List, field_String : "citationCount"] :=
	With[{response = apiCitationsFull[articles, field]},
		If[AssociationQ[response],
			KeyValueMap[{#1, Lookup[#2, field]} &, response],
			response
		]
	];


ArXivCitationsTotal[id_String, field_String : "citationCount"] :=
	ArXivCitationsTotal[{id}, field];


(* ::Subsubsection:: *)
(*ArXivCitations*)


(*arXiv ids of the articles citing one article, from its entry in the API answer*)
citingIDs[entry_] :=
	DeleteDuplicates@Cases[
		Lookup[Replace[entry, Null -> <||>], "citations", {}],
		KeyValuePattern["externalIds" -> KeyValuePattern["ArXiv" -> id_String]] :> id
	];


(*one request takes at most 500 articles and returns at most 9999 citations, counted over
all its articles together: beyond that, some articles silently come back with none.
So the citation totals are asked first, and the articles are grouped below both limits*)
$batchArticles = 500;
$batchCitations = 9999;
$groupCitations = 9000;


citationGroups[totals_Association] :=
	Module[{groups = {}, group = {}, sum = 0},
		KeyValueMap[
			Function[{id, total},
				If[group =!= {} && (Length[group] >= $batchArticles || sum + total > $groupCitations),
					AppendTo[groups, group]; group = {}; sum = 0];
				AppendTo[group, id]; sum += total
			],
			totals
		];
		DeleteCases[Append[groups, group], {}]
	];


citingGroup[group_List, pause_] :=
	Module[{response},
		Pause[pause];
		response = apiCitationsFull[group, "citations.externalIds"];
		Which[
			!ListQ[response] || Length[response] =!= Length[group],
				<||>,
			(*limit reached in spite of the grouping: ask again, half of the articles at a time*)
			Length[group] > 1 &&
				Total[Map[Length[Lookup[Replace[#, Null -> <||>], "citations", {}]] &, response]] >= $batchCitations,
				Join @@ Map[citingGroup[#, pause] &, Partition[group, UpTo[Ceiling[Length[group]/2]]]],
			True,
				AssociationThread[group, Map[citingIDs, response]]
		]
	];


(*association article -> arXiv ids of the articles citing it, with all the articles in
a few requests; the articles of a failed request are left out*)
apiCitations[articles_List, pause_] :=
	Module[{totals},
		totals = Association@Map[
			Function[chunk,
				Pause[pause];
				With[{response = apiCitationsFull[chunk]},
					If[AssociationQ[response],
						(*an article unknown to Semantic Scholar counts as never cited*)
						AssociationMap[Lookup[Lookup[response, #, <||>], "citationCount", 0] &, chunk],
						<||>
					]
				]
			],
			Partition[articles, UpTo[$batchArticles]]
		];
		Scan[Message[ArXivCitations::max, #, $batchCitations] &, Keys@Select[totals, # > $batchCitations &]];
		Join[
			Map[{} &, Select[totals, # === 0 &]],
			Association@Map[citingGroup[#, pause] &, citationGroups[Select[totals, # > 0 &]]]
		]
	];


Options[ArXivCitations] = {"RateLimit" -> 2};


(*citing articles already retrieved. Only successful answers are stored: a failed
request may be transient (e.g. a throttled API), so the next call has to try again*)
$citations = <||>;


ArXivCitations[idL : {___String}, OptionsPattern[]] :=
	With[{new = DeleteDuplicates@Select[idL, !KeyExistsQ[$citations, #] &]},
		If[new =!= {}, AssociateTo[$citations, apiCitations[new, OptionValue["RateLimit"]]]];
		Association@Map[# -> Lookup[$citations, #, $Failed] &, idL]
	];


ArXivCitations[id_String, opts : OptionsPattern[]] :=
	First@ArXivCitations[{id}, opts];


(* ::Subsubsection:: *)
(*ArXivCitationsAuthor*)


(*flat list of rules article -> citing article; the articles whose request failed,
after its message, give no rule*)
citationPairs[articles_List] :=
	Flatten@KeyValueMap[
		If[ListQ[#2], Thread[#1 -> #2], {}] &,
		ArXivCitations[DeleteDuplicates[articles]]
	];


(*not memoized: the citing articles are already stored one article at a time, so that
calling again costs nothing and completes what a failed request left out*)
ArXivCitationsAuthor[author_String, cat___] :=
	citationPairs[Flatten@Values@ArXivAuthorArticles[author, cat]];

ArXivCitationsAuthor[author_Entity] :=
	citationPairs[ArXivAuthorArticles[author]];

ArXivCitationsAuthor[authorL_List, cat___] := Flatten@Map[ArXivCitationsAuthor[#, cat] &, authorL];

ArXivCitationsAuthor[authorL_List, catL_List] :=
	Flatten@MapThread[ArXivCitationsAuthor[#1, #2] &, {authorL, catL}];


(* ::Subsubsection:: *)
(*ArXivCitationsGraph*)


Options[arXivGraphIterate] = Join[{"3D" -> False}, Options[Graph]];


arXivGraphIterate[ids_List, n_Integer, options : OptionsPattern[]] :=
	Module[{levelEdges, levelIDs, vertices, edges, vertexStyle, graphOptions},

		(*level k holds the edges from the articles of level k-1 to the articles citing them*)
		levelIDs[0] = ids;
		Do[
			levelEdges[k] = citationPairs[levelIDs[k - 1]];
			levelIDs[k] = Union@Values[levelEdges[k]],
			{k, n}];

		edges = DeleteDuplicates@Flatten@Table[levelEdges[k], {k, n}];
		vertices = Union@Flatten[{ids, Table[levelIDs[k], {k, n}]}];

		(*color the seed articles red and each citation level with its own hue*)
		vertexStyle = Join[
			Thread[ids -> Hue[0]],
			Flatten@Table[
				Thread[Complement[levelIDs[k], ids, Sequence @@ Table[levelIDs[l], {l, k - 1}]] -> Hue[k/(3 n)]],
				{k, n}]
		];

		graphOptions = Sequence @@ FilterRules[Join[{VertexStyle -> vertexStyle}, Flatten[{options}]], Options[Graph]];

		If[!OptionValue["3D"],
			Graph[vertices, edges, graphOptions],
			Graph3D[vertices, edges, graphOptions]
		]
	];


arXivGraphIterate[id_String, n_Integer, options : OptionsPattern[]] :=
	arXivGraphIterate[{id}, n, options];


Options[ArXivCitationsGraph] = Options[arXivGraphIterate];

ArXivCitationsGraph[id_, options : OptionsPattern[]] := arXivGraphIterate[id, 1, options];
ArXivCitationsGraph[id_, n_Integer, options : OptionsPattern[]] := arXivGraphIterate[id, n, options];


(* ::Subsubsection:: *)
(*ArXivAuthorGraph*)


Options[ArXivAuthorGraph] = Options[arXivGraphIterate];

ArXivAuthorGraph[author_Entity, options : OptionsPattern[]] :=
	ArXivCitationsGraph[ArXivAuthorArticles[author], options];

ArXivAuthorGraph[author_String, cat___, options : OptionsPattern[]] :=
	ArXivCitationsGraph[Flatten@Values@ArXivAuthorArticles[author, cat], options];

ArXivAuthorGraph[authorL_List, cat___, options : OptionsPattern[]] :=
	ArXivCitationsGraph[Flatten@Values@ArXivAuthorArticles[authorL, cat], options];

ArXivAuthorGraph[authorL_List, catL_List, options : OptionsPattern[]] :=
	ArXivCitationsGraph[Flatten@Values@ArXivAuthorArticles[authorL, catL], options];

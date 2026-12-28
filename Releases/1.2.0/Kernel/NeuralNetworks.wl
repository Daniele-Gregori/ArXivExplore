(* ::Package:: *)

(* ::Section:: *)
(*5. Neural networks*)


(* ::Subsection:: *)
(*Vocabularies*)


(* ::Subsubsection::Closed:: *)
(*Vocabulary titles*)


Options[ArXivVocabularyTitles]={"Stopwords"->False,"Dollar"->True};


ArXivVocabularyTitles[catL_List,OptionsPattern[ArXivVocabularyTitles]]:=
	ArXivVocabularyTitles[catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
								Union@Flatten@Map[Union@Flatten@Values[arXivTitlesCleanID[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]&,catL]


ArXivVocabularyTitles[cut_Integer,OptionsPattern[ArXivVocabularyTitles]]:=
		ArXivVocabularyTitles[Keys@ArXivTopCategories[cut],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
ArXivVocabularyTitles[cat_String]:=
		ArXivVocabularyTitles[cat]=ArXivVocabularyTitles[{cat}]
ArXivVocabularyTitles[{cat_String,All}]:=
		ArXivVocabularyTitles[{cat,All}]=ArXivVocabularyTitles[{{cat,All}}]


(* ::Subsubsection::Closed:: *)
(*Vocabulary abstracts*)


Options[ArXivVocabularyAbstracts]={"Stopwords"->False,"Dollar"->True};


ArXivVocabularyAbstracts[catL_List,OptionsPattern[ArXivVocabularyAbstracts]]:=ArXivVocabularyAbstracts[catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Union@Flatten@Map[Union@Flatten@Values[arXivAbstractsCleanID[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]&,catL];



ArXivVocabularyAbstracts[cut_Integer,OptionsPattern[ArXivVocabularyAbstracts]]:=
		ArXivVocabularyAbstracts[Keys@ArXivTopCategories[cut],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
ArXivVocabularyAbstracts[cat_String]:=ArXivVocabularyAbstracts[cat]=ArXivVocabularyAbstracts[{cat}]
ArXivVocabularyAbstracts[{cat_String,All}]:=ArXivVocabularyAbstracts[{cat,All}]=ArXivVocabularyAbstracts[{{cat,All}}]


(* ::Subsubsection::Closed:: *)
(*Vocabulary introductions*)


(*to improve with more cleaning options*)


Options[ArXivVocabularyIntroductions]={"Stopwords"->False,"Dollar"->True};


ArXivVocabularyIntroductions[idL_List,thresh___:50000,OptionsPattern[ArXivVocabularyIntroductions]]:=
		Union@Flatten@Values@arXivTeXIntroductionListClean[idL,thresh,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


ArXivVocabularyIntroductions[idL_List,OptionsPattern[ArXivVocabularyIntroductions]]:=ArXivVocabularyIntroductions[idL,50000,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
ArXivVocabularyIntroductions[id_String,OptionsPattern[ArXivVocabularyIntroductions]]:=ArXivVocabularyIntroductions[{id},"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


(* ::Subsection:: *)
(*Embeddings*)


(* ::Subsubsection::Closed:: *)
(*Embedding Layer*)


(*since 1.2.0 further dimension for SequenceIndicesLayer is given as option*)
Options[embeddingVoc]={"SequenceIndicesLayerArgument"->50};
embeddingVoc[depth_, enc_NetEncoder,opts:OptionsPattern[embeddingVoc]] :=
	 NetGraph @
		FunctionLayer[
			Module[{emb1, emb2, posembed},
				emb1 = EmbeddingLayer[depth][#Input];
				posembed = SequenceIndicesLayer[OptionValue["SequenceIndicesLayerArgument"]][#Input];
				emb2 = EmbeddingLayer[depth][posembed];
				emb1 + emb2
			]&
			,
			"Input" -> {"Varying", enc}
		]
embeddingVoc[depth_, vocabulary_List,opts:OptionsPattern[embeddingVoc]] :=
	embeddingVoc[depth,NetEncoder[{"Class", vocabulary}]]


(* ::Subsection:: *)
(*NNs*)


(* ::Subsubsection::Closed:: *)
(*Recurrent Layers*)


netRecurrentElem[dim_Integer,drop_]:=NetGraph[
												{"Drop1"->DropoutLayer[drop],
												"LSTM1"->LongShortTermMemoryLayer[dim,"Input"->{"Varying",dim}],
												"SL1"->SequenceLastLayer[]},

												{NetPort["In1"]->"Drop1","Drop1"->"LSTM1","LSTM1"->"SL1","SL1"->NetPort["Out"]},

												"In1"->{"Varying",dim},"Out"->Automatic
												]


(* ::Subsubsection::Closed:: *)
(*Transformer Layers*)


selfAttentionBlock[depth_, heads_,drop_:0.5] := NetInitialize[
	NetGraph[
		FunctionLayer[
			Module[{keys, queries, values, seq},
			keys = LinearLayer[{heads, Floor[depth / heads]}] /@ #Input;
			values = LinearLayer[{heads, Floor[depth / heads]}] /@ #Input;
			queries = LinearLayer[{heads, Floor[depth / heads]}] /@ #Input;
			queries = queries / Sqrt[Floor[depth / heads]];
			seq = AttentionLayer["Dot", "MultiHead" -> True, "Mask" -> "Causal"][{keys, values, queries}];
			seq = LinearLayer[depth] /@ seq;
			seq = DropoutLayer[drop][seq];
			seq = seq + #Input;
			NormalizationLayer[2 ;; , "Same", "Epsilon" -> 1 / 10^12][seq]
			]&
			,
			"Input" -> {"Varying", depth}
		]
	]
]


feedForwardBlock[depth_,heads_] := NetInitialize[
	NetGraph[
		FunctionLayer[
			Module[{seq},
				seq = LinearLayer[heads * depth] /@ #Input;
				seq = ElementwiseLayer["GELU"][seq];
				seq = LinearLayer[depth] /@ seq;
				seq = seq + #Input;
				NormalizationLayer[2 ;; , "Same", "Epsilon" -> 1 / 10^12][seq]
			]&
			,
			"Input" -> {"Varying", depth}
		]
	]
]


Options[decoderNet]={"SequenceIndicesLayerArgument"->50,"DropoutLevel"->0.5};
decoderNet[depth_, heads_, blocks_, vocabulary_List,opts:OptionsPattern[decoderNet]] :=
	decoderNet[depth,heads,blocks,NetEncoder[{"Class", vocabulary}],opts]
decoderNet[depth_, heads_, blocks_, enc_NetEncoder,opts:OptionsPattern[decoderNet]] := Module[
	{embeddingblock, decoderblock},
	embeddingblock = embeddingVoc[depth, enc,"SequenceIndicesLayerArgument"->OptionValue["SequenceIndicesLayerArgument"]];
	decoderblock = NetFlatten@NetChain[{selfAttentionBlock[depth, heads,OptionValue["DropoutLevel"]], feedForwardBlock[depth,heads]}];
	NetGraph@FunctionLayer[
		Module[
			{emb, block},
			emb=embeddingblock[#Input];
			block=decoderblock[emb];
			Table[block=decoderblock[block], blocks-1];
			SequenceLastLayer[]@block
		]&,
		"Input" -> {"Varying", enc},
		"Output"-> Automatic
	]
]		


(*netTransformerElem[dim_Integer,drop_,voc_List,sila_]:=NetGraph[
												{"Decoder"->decoderNet[dim,1,1,voc,"DropoutLevel"->drop,"SequenceIndicesLayerArgument"->sila]},

												{NetPort["In1"]->"Decoder","Decoder"->NetPort["Out"]},

												"In1"->{"Varying",NetEncoder[{"Class", voc}]},"Out"->Automatic
												]
netTransformerElem[dim_Integer,drop_,enc_NetEncoder,sila_]:=NetGraph[
												{"Decoder"->decoderNet[dim,1,1,enc,"DropoutLevel"->drop,"SequenceIndicesLayerArgument"->sila]},

												{NetPort["In1"]->"Decoder","Decoder"->NetPort["Out"]},

												"In1"->{"Varying",enc},"Out"->Automatic
												]*)
netTransformerElem[dim_Integer,drop_,enc_NetEncoder,sila_]:=decoderNet[dim,1,1,enc,"DropoutLevel"->drop,"SequenceIndicesLayerArgument"->sila]
netTransformerElem[dim_Integer,drop_,voc_List,sila_]:=decoderNet[dim,1,1,NetEncoder[{"Class", voc}],"DropoutLevel"->drop,"SequenceIndicesLayerArgument"->sila]


(* ::Subsubsection::Closed:: *)
(*Classifier net*)


ClearAll[arXivClassifyNet,ArXivClassifyCategoriesNet]


Options[arXivClassifyNet]={"Titles"->False,"Abstracts"->True,"Introductions"->False,"Architecture"->"Recurrent","Stopwords"->False,"Dollar"->True,"SequenceIndicesLayerArgument"->50,"Nonlinearities"->Ramp};


arXivClassifyNet[classes_List,catL_List,dim_List,drop_Real,idL___List,options:OptionsPattern[arXivClassifyNet]]:=
	arXivClassifyNet[classes,catL,dim,drop,idL,options]=
			Block[{ 
					vocT,vocA,vocI,encT,encA,encI,
					nlin=OptionValue["Nonlinearities"],
					sila=OptionValue["SequenceIndicesLayerArgument"],
					chainT,chainA,chainI,graphTA,graphTI,graphAI,graphTAI},
					
					
					Which[
					
						(*only titles*)
						OptionValue["Titles"]&&!OptionValue["Abstracts"]&&!OptionValue["Introductions"],
						vocT=ArXivVocabularyTitles[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encT=NetEncoder[{"Class", vocT}];
						chainT={NetPort["InTitles"]->"preTitles","preTitles"->"Nlin1","Nlin1"->"Lin1","Lin1"->"Nlin2","Nlin2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preTitles"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encT,"SequenceIndicesLayerArgument"->sila]],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[2]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							chainT,
							
							"InTitles"->encT,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preTitles"->netTransformerElem[dim[[1]],drop,encT,sila],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[2]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							chainT,
							
							"InTitles"->encT,
							"Out"->NetDecoder[{"Class",classes}]
							]],
						
						(*only abstracts*)	
						!OptionValue["Titles"]&&OptionValue["Abstracts"]&&!OptionValue["Introductions"],
						vocA=ArXivVocabularyAbstracts[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encA=NetEncoder[{"Class", vocA}];
						chainA={NetPort["InAbstracts"]->"preAbstracts","preAbstracts"->"Nlin1","Nlin1"->"Lin1","Lin1"->"Nlin2","Nlin2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preAbstracts"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encA,"SequenceIndicesLayerArgument"->sila]],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[2]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							chainA,
							
							"InAbstracts"->encA,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preAbstracts"->netTransformerElem[dim[[1]],drop,encA,sila],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[2]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							chainA,
							
							"InAbstracts"->encA,
							"Out"->NetDecoder[{"Class",classes}]
							]],
							
						(*only introductions*)	
						!OptionValue["Titles"]&&!OptionValue["Abstracts"]&&OptionValue["Introductions"],
						vocI=ArXivVocabularyIntroductions[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encI=NetEncoder[{"Class", vocI}];
						chainI={NetPort["InIntroductions"]->"preIntroductions","preIntroductions"->"Nlin1","Nlin1"->"Lin1","Lin1"->"Nlin2","Nlin2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preIntroductions"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encI,"SequenceIndicesLayerArgument"->sila]],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[2]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							chainI,
							
							"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preIntroductions"->netTransformerElem[dim[[1]],drop,encI,sila],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[2]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							chainI,
							
							"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							]],
						
						(*titles and abstracts*)
						OptionValue["Titles"]&&OptionValue["Abstracts"]&&!OptionValue["Introductions"],
						vocT=ArXivVocabularyTitles[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encT=NetEncoder[{"Class", vocT}];
						vocA=ArXivVocabularyAbstracts[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encA=NetEncoder[{"Class", vocA}];
						graphTA={NetPort["InTitles"]->"preTitles",NetPort["InAbstracts"]->"preAbstracts",
							"preTitles"->"Cat","preAbstracts"->"Cat",
							"Cat"->"Nlin1","Nlin1"->"Lin1",
							"Lin1"->"Nlin2","Nlin2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preTitles"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encT,"SequenceIndicesLayerArgument"->sila]],
							"preAbstracts"->NetPrepend[netRecurrentElem[dim[[2]],drop],embeddingVoc[dim[[2]],encA,"SequenceIndicesLayerArgument"->sila]],
							"Cat"->CatenateLayer[],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[3]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphTA,
							
							"InTitles"->encT,"InAbstracts"->encA,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preTitles"->netTransformerElem[dim[[1]],drop,encT,sila],
							"preAbstracts"->netTransformerElem[dim[[2]],drop,encA,sila],
							"Cat"->CatenateLayer[],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[3]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphTA,
							
							"InTitles"->encT,"InAbstracts"->encA,
							"Out"->NetDecoder[{"Class",classes}]
							]],
							
						(*titles and introductions*)
						OptionValue["Titles"]&&!OptionValue["Abstracts"]&&OptionValue["Introductions"],
						vocT=ArXivVocabularyTitles[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encT=NetEncoder[{"Class", vocT}];
						vocI=ArXivVocabularyIntroductions[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encI=NetEncoder[{"Class", vocI}];
						graphTI={NetPort["InTitles"]->"preTitles",NetPort["InIntroductions"]->"preIntroductions",
							"preTitles"->"Cat","preIntroductions"->"Cat",
							"Cat"->"Nlin1","Nlin1"->"Lin1",
							"Lin1"->"Nlin2","Nlin2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preTitles"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encT,"SequenceIndicesLayerArgument"->sila]],
							"preIntroductions"->NetPrepend[netRecurrentElem[dim[[2]],drop],embeddingVoc[dim[[2]],encI,"SequenceIndicesLayerArgument"->sila]],
							"Cat"->CatenateLayer[],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[3]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphTI,
							
							"InTitles"->encT,"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preTitles"->netTransformerElem[dim[[1]],drop,encT,sila],
							"preIntroductions"->netTransformerElem[dim[[2]],drop,encI,sila],
							"Cat"->CatenateLayer[],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[3]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphTI,
							
							"InTitles"->encT,"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							]],
							
						(*abstracts and introductions*)
						!OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],
						vocA=ArXivVocabularyAbstracts[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encA=NetEncoder[{"Class", vocA}];
						vocI=ArXivVocabularyIntroductions[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encI=NetEncoder[{"Class", vocI}];
						graphAI={NetPort["InAbstracts"]->"preAbstracts",NetPort["InIntroductions"]->"preIntroductions",
							"preAbstracts"->"Cat","preIntroductions"->"Cat",
							"Cat"->"Nlin1","Nlin1"->"Lin1",
							"Lin1"->"Nlin2","Nlin2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preAbstracts"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encA,"SequenceIndicesLayerArgument"->sila]],
							"preIntroductions"->NetPrepend[netRecurrentElem[dim[[2]],drop],embeddingVoc[dim[[2]],encI,"SequenceIndicesLayerArgument"->sila]],
							"Cat"->CatenateLayer[],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[3]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphAI,
							
							"InAbstracts"->encA,"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preAbstracts"->netTransformerElem[dim[[1]],drop,encA,sila],
							"preIntroductions"->netTransformerElem[dim[[2]],drop,encI,sila],
							"Cat"->CatenateLayer[],
							"Nlin1"->nlin,"Lin1"->LinearLayer[dim[[3]]],
							"Nlin2"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphAI,
							
							"InAbstracts"->encA,"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							]],
							
						
						(*titles, abstracts and introductions*)
						OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],	
						vocT=ArXivVocabularyTitles[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encT=NetEncoder[{"Class", vocT}];
						vocA=ArXivVocabularyAbstracts[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encA=NetEncoder[{"Class", vocA}];
						vocI=ArXivVocabularyIntroductions[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
						encI=NetEncoder[{"Class", vocI}];
						graphTAI={NetPort["InTitles"]->"preTitles",NetPort["InAbstracts"]->"preAbstracts",
									NetPort["InIntroductions"]->"preIntroductions",
									"preTitles"->"Cat1","preAbstracts"->"Cat1",
									"preIntroductions"->"Cat2",
									"Cat1"->"Nlin1","Nlin1"->"Cat2",
									"Cat2"->"Nlin2","Nlin2"->"Lin1",
									"Lin1"->"Nlin3","Nlin3"->"Lin2",
									"Lin2"->"Soft","Soft"->NetPort["Out"]};
						Which[
						OptionValue["Architecture"]=="Recurrent",
						NetGraph[
							{"preTitles"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],encT,"SequenceIndicesLayerArgument"->sila]],
							"preAbstracts"->NetPrepend[netRecurrentElem[dim[[2]],drop],embeddingVoc[dim[[2]],encA,"SequenceIndicesLayerArgument"->sila]],
							"preIntroductions"->NetPrepend[netRecurrentElem[dim[[3]],drop],embeddingVoc[dim[[3]],encI,"SequenceIndicesLayerArgument"->sila]],
							"Cat1"->CatenateLayer[],
							"Cat2"->CatenateLayer[],
							"Nlin1"->nlin,
							"Nlin2"->nlin,"Lin1"->LinearLayer[dim[[4]]],
							"Nlin3"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphTAI,
					
							"InTitles"->encT,"InAbstracts"->encA,"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							],
						OptionValue["Architecture"]=="Transformer",
						NetGraph[
							{"preTitles"->netTransformerElem[dim[[1]],drop,encT,sila],
							"preAbstracts"->netTransformerElem[dim[[2]],drop,encA,sila],
							"preIntroductions"->netTransformerElem[dim[[3]],drop,encI,sila],
							"Cat1"->CatenateLayer[],
							"Cat2"->CatenateLayer[],
							"Nlin1"->nlin,
							"Nlin2"->nlin,"Lin1"->LinearLayer[dim[[4]]],
							"Nlin3"->nlin,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							graphTAI,
							
							"InTitles"->encT,"InAbstracts"->encA,"InIntroductions"->encI,
							"Out"->NetDecoder[{"Class",classes}]
							]]]
					]


Options[ArXivClassifyCategoriesNet]=Options[arXivClassifyNet];


ArXivClassifyCategoriesNet[catL_List,dim_List,drop_Real,idL___List,options:OptionsPattern[ArXivClassifyCategoriesNet]]:=
	ArXivClassifyCategoriesNet[catL,dim,drop,idL,options]=
			arXivClassifyNet[catL,catL,dim,drop,idL,options] 
					
ArXivClassifyCategoriesNet[catL_List,dim_Integer,drop_Real,idL___,options:OptionsPattern[ArXivClassifyCategoriesNet]]:=
		If[!OptionValue["Introductions"],
			ArXivClassifyCategoriesNet[catL,{dim,dim,dim},drop,idL,options],
			ArXivClassifyCategoriesNet[catL,{dim,dim,dim,dim},drop,idL,options]
			]

ArXivClassifyCategoriesNet[cut_Integer,dim_List,drop_Real,idL___,options:OptionsPattern[ArXivClassifyCategoriesNet]]:=
	ArXivClassifyCategoriesNet[Keys@ArXivTopCategories[cut],dim,drop,idL,options]

ArXivClassifyCategoriesNet[cut_Integer,dim_Integer,drop_Real,idL___,options:OptionsPattern[ArXivClassifyCategoriesNet]]:=
	ArXivClassifyCategoriesNet[Keys@ArXivTopCategories[cut],dim,drop,idL,options]


Options[ArXivClassifyAuthorsNet]=Options[arXivClassifyNet];


ArXivClassifyAuthorsNet[authorL:{_Entity..},dim_List,drop_Real,idL_List,options:OptionsPattern[ArXivClassifyAuthorsNet]]:=
	arXivClassifyNet[Map[EntityValue[#,"Label"]&,authorL],
								Union@Flatten@Map[EntityValue[#,"Categories"]&,authorL],
								dim,drop,idL,options]


ArXivClassifyAuthorsNet[authorL:{_Entity..},dim_List,drop_Real,options:OptionsPattern[ArXivClassifyAuthorsNet]]:=
	arXivClassifyNet[Map[EntityValue[#,"Label"]&,authorL],
								Union@Flatten@Map[EntityValue[#,"Categories"]&,authorL],
								dim,drop,
								Union@Flatten@Map[EntityValue[#,"Articles"]&,authorL],
								options]


ArXivClassifyAuthorsNet[authorL:{_Entity..},dim_Integer,drop_Real,idL___List,options:OptionsPattern[ArXivClassifyAuthorsNet]]:=
	ArXivClassifyAuthorsNet[authorL,
							If[!OptionValue["Introductions"],Table[dim,3],Table[dim,4]],
							drop,idL,options]


ArXivClassifyAuthorsNet[authorL:{_String..},catL_List,dim_List,drop_Real,idL___List,options:OptionsPattern[ArXivClassifyAuthorsNet]](*/;Length@dim===3*):=
	arXivClassifyNet[authorL,catL,
								dim,drop,idL,options]


ArXivClassifyAuthorsNet[authorL:{_String..},catL_List,dim_Integer,drop_Real,idL___List,options:OptionsPattern[ArXivClassifyAuthorsNet]]:=
	ArXivClassifyAuthorsNet[authorL,catL,
							If[!OptionValue["Introductions"],Table[dim,3],Table[dim,4]],
							drop,idL,options]

ArXivClassifyAuthorsNet[authorL:{_String..},cat_,dim_List,drop_Real,idL___List,options:OptionsPattern[ArXivClassifyAuthorsNet]]:=
	ArXivClassifyAuthorsNet[authorL,{cat},dim,drop,idL,options]

ArXivClassifyAuthorsNet[authorL:{_String..},cat_,dim_Integer,drop_Real,idL___List,options:OptionsPattern[ArXivClassifyAuthorsNet]]:=
	ArXivClassifyAuthorsNet[authorL,{cat},
							If[!OptionValue["Introductions"],Table[dim,3],Table[dim,4]],
							drop,idL,options]


(* ::Subsection:: *)
(*Training and testing sets (to refactor)*)


(* ::Subsubsection::Closed:: *)
(*Train & test category*)


Options[ArXivClassifyCategoriesTrainTest]={"Titles"->False,"Abstracts"->True,"Introductions"->False,"Stopwords"->False,"Dollar"->True};


arXivClassifyCategoriesTrainTestBlock[idL_,options:OptionsPattern[ArXivClassifyCategoriesTrainTest]]:=
					Block[{listFull,catFullL,td},
							catFullL=Map[ArXivCategoriesPrimary,idL];
							
							listFull=Which[
										
										OptionValue["Titles"]&&!OptionValue["Abstracts"]&&!OptionValue["Introductions"],
										MapThread[
										Association["InTitles"->#1,"Out"->#2]&,
												{arXivTitlesCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}],
												
										!OptionValue["Titles"]&&OptionValue["Abstracts"]&&!OptionValue["Introductions"],
										MapThread[
										Association["InAbstracts"->#1,"Out"->#2]&,
												{arXivAbstractsCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}],
												
										!OptionValue["Titles"]&&!OptionValue["Abstracts"]&&OptionValue["Introductions"],
										MapThread[
										Association["InIntroductions"->#1,"Out"->#2]&,
												{Values@arXivTeXIntroductionListClean[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}],
										
										OptionValue["Titles"]&&OptionValue["Abstracts"]&&!OptionValue["Introductions"],
										MapThread[
										Association["InTitles"->#1,"InAbstracts"->#2,"Out"->#3]&,
												{arXivTitlesCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												arXivAbstractsCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}],
										
										OptionValue["Titles"]&&!OptionValue["Abstracts"]&&OptionValue["Introductions"],
										MapThread[
										Association["InTitles"->#1,"InIntroductions"->#2,"Out"->#3]&,
												{arXivTitlesCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												Values@arXivTeXIntroductionListClean[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}],
												
										!OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],
										MapThread[
										Association["InAbstracts"->#1,"InIntroductions"->#2,"Out"->#3]&,
												{arXivAbstractsCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												Values@arXivTeXIntroductionListClean[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}],
												
										OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],
										MapThread[
										Association["InTitles"->#1,"InAbstracts"->#2,"InIntroductions"->#3,"Out"->#4]&,
												{arXivTitlesCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												arXivAbstractsCleanID[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												Values@arXivTeXIntroductionListClean[idL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
												catFullL}]];
												
							(*examples with an empty input, e.g. a missing abstract, are dropped: the net needs length>=1*)
							listFull=Select[listFull,FreeQ[Values[#],{},{1}]&];
							td=TakeDrop[RandomSample@listFull,
							Floor[9/10 Length[listFull]]];
							Map[Merge[#,Identity]&,td]]


ArXivClassifyCategoriesTrainTest[idL_List,options:OptionsPattern[ArXivClassifyCategoriesTrainTest]]:=
	arXivClassifyCategoriesTrainTestBlock[idL,options]


ArXivClassifyCategoriesTrainTest[catL_List,nids_Integer,options:OptionsPattern[ArXivClassifyCategoriesTrainTest]]:=
	arXivClassifyCategoriesTrainTestBlock[Flatten@Map[RandomSample[ArXivIDs[#],UpTo@nids]&,catL],options]


ArXivClassifyCategoriesTrainTest[cut_Integer,nids_Integer,options:OptionsPattern[ArXivClassifyCategoriesTrainTest]]:=
			ArXivClassifyCategoriesTrainTest[Keys@ArXivTopCategories[cut],nids,options]							


(* ::Subsubsection::Closed:: *)
(*Train & test authors*)


Options[ArXivClassifyAuthorsTrainTest]={"Titles"->False,"Abstracts"->True,"Introductions"->False,"Stopwords"->False,"Dollar"->True};


ArXivClassifyAuthorsTrainTest[authorL:{_Entity..},idL_List,options:OptionsPattern[ArXivClassifyAuthorsTrainTest]]:=
						Block[{listIDs,listCats,listFull,classes,categories,catUni,names,td},
								classes=Map[EntityValue[#,"Label"]&,authorL];
								listIDs[argaut_]:=Cases[idL,Alternatives@@ArXivAuthorArticles[argaut]];
								categories=Union@Flatten@Map[EntityValue[#,"Categories"]&,authorL];
								listFull=Which[
											
											OptionValue["Titles"]&&!OptionValue["Abstracts"]&&!OptionValue["Introductions"],
											MapThread[
													Association["InTitles"->#1,"Out"->#2]&,
															{Flatten[Map[
															arXivTitlesCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													],
											
											!OptionValue["Titles"]&&OptionValue["Abstracts"]&&!OptionValue["Introductions"],
											MapThread[
													Association["InAbstracts"->#1,"Out"->#2]&,
															{Flatten[Map[
															arXivAbstractsCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													],
													
											!OptionValue["Titles"]&&!OptionValue["Abstracts"]&&OptionValue["Introductions"],
											MapThread[
													Association["InIntroductions"->#1,"Out"->#2]&,
															{Flatten[Map[
															Values@arXivTeXIntroductionListClean[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													],
													
											OptionValue["Titles"]&&OptionValue["Abstracts"]&&!OptionValue["Introductions"],
											MapThread[
													Association["InTitles"->#1,"InAbstracts"->#2,"Out"->#3]&,
															{Flatten[Map[
															arXivTitlesCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															arXivAbstractsCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													],
											
											OptionValue["Titles"]&&!OptionValue["Abstracts"]&&OptionValue["Introductions"],
											MapThread[
													Association["InTitles"->#1,"InIntroductions"->#2,"Out"->#3]&,
															{Flatten[Map[
															arXivTitlesCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Values@arXivTeXIntroductionListClean[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													],
													
											!OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],
											MapThread[
													Association["InAbstracts"->#1,"InIntroductions"->#2,"Out"->#3]&,
															{Flatten[Map[
															arXivAbstractsCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Values@arXivTeXIntroductionListClean[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													],
											
											OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],
											MapThread[
													Association["InTitles"->#1,"InAbstracts"->#2,"InIntroductions"->#3,"Out"->#4]&,
															{Flatten[Map[
															arXivTitlesCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															arXivAbstractsCleanID[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Values@arXivTeXIntroductionListClean[listIDs[#],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,
																	authorL],1],
															Flatten[Map[
															Table[EntityValue[#,"Label"],Length[listIDs[#]]]&,
																	authorL],1]}
													]];
								(*examples with an empty input, e.g. a missing abstract, are dropped: the net needs length>=1*)
								listFull=Select[listFull,FreeQ[Values[#],{},{1}]&];
								td=TakeDrop[RandomSample@listFull,
								Floor[9/10 Length[listFull]]];
								Map[Merge[#,Identity]&,td]]


ArXivClassifyAuthorsTrainTest[authorL:{_Entity..},nids_Integer,options:OptionsPattern[ArXivClassifyAuthorsTrainTest]]:=
	ArXivClassifyAuthorsTrainTest[authorL,Flatten@Map[RandomSample[ArXivAuthorArticles[#],UpTo@nids]&,authorL],options]


(* ::Subsection:: *)
(*Features*)


(* ::Subsubsection::Closed:: *)
(*Features Categories*)


(*net*)


(*since 1.2.0 same options as the classifier net*)
Options[ArXivFeaturesCategoriesNet]=Options[arXivClassifyNet];


ArXivFeaturesCategoriesNet[catL_List,m_Integer:5000,dimL_List:{64,128,32},drop_Real:0.5,rounds_Integer:5,options:OptionsPattern[ArXivFeaturesCategoriesNet]]:=
ArXivFeaturesCategoriesNet[catL,m,dimL,drop,rounds,options]=
	Block[{ids,train,test,net,netTrain,netAccuracy,netF1,netConfusion},
		(*same articles for the training set and, if needed, the introductions vocabulary*)
		ids=Flatten@Map[RandomSample[ArXivIDs[#],UpTo@m]&,catL];
		{train,test}=ArXivClassifyCategoriesTrainTest[ids,Sequence@@FilterRules[{options},Options[ArXivClassifyCategoriesTrainTest]]];
		net=ArXivClassifyCategoriesNet[catL,dimL,drop,Sequence@@If[OptionValue["Introductions"],{ids},{}],options];
		netTrain=
			NetTrain[net,train,All,ValidationSet->Scaled[0.1],MaxTrainingRounds->rounds]//Sow;
		{netAccuracy,netF1,netConfusion}=NetMeasurements[netTrain["TrainedNet"],test,{"Accuracy","F1Score","ConfusionMatrixPlot"}];
		AssociationThread[{"Accuracy","F1Score","ConfusionMatrixPlot"},{netAccuracy,netF1,netConfusion}]//Sow;
		NetDelete[netTrain["TrainedNet"],{"Soft","Lin2",
			If[OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],"Nlin3","Nlin2"]}]]


ArXivFeaturesCategoriesNet[catL_List,options:OptionsPattern[ArXivFeaturesCategoriesNet]]:=ArXivFeaturesCategoriesNet[catL,options]=
		ArXivFeaturesCategoriesNet[catL,5000,{64,128,32},0.5,5,options]


ArXivFeaturesCategoriesNet[n_Integer,m_Integer:5000,dimL_List:{64,128,32},drop_Real:0.5,rounds_Integer:5,options:OptionsPattern[ArXivFeaturesCategoriesNet]]:=
	ArXivFeaturesCategoriesNet[Union@Keys@ArXivTopCategories[n],m,dimL,drop,rounds,options]


ArXivFeaturesCategoriesNet[n_Integer,options:OptionsPattern[ArXivFeaturesCategoriesNet]]:=ArXivFeaturesCategoriesNet[n,options]=
		ArXivFeaturesCategoriesNet[n,5000,{64,128,32},0.5,5,options]


(*set*)


(*since 1.2.0 the cleaned inputs are selected with the same options as the training sets*)
Options[arXivFeaturesSetInputs]={"Titles"->False,"Abstracts"->True,"Introductions"->False,"Stopwords"->False,"Dollar"->True};


arXivFeaturesSetInputs[ids_Association,OptionsPattern[arXivFeaturesSetInputs]]:=
	Association@{
		If[OptionValue["Titles"],
			"InTitles"->Map[arXivTitlesCleanID[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,ids],Nothing],
		If[OptionValue["Abstracts"],
			"InAbstracts"->Map[arXivAbstractsCleanID[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,ids],Nothing],
		If[OptionValue["Introductions"],
			"InIntroductions"->Map[Values@arXivTeXIntroductionListClean[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,ids],Nothing]}


Options[ArXivFeaturesCategoriesSet]=Options[arXivFeaturesSetInputs];


ArXivFeaturesCategoriesSet[idL_List,options:OptionsPattern[ArXivFeaturesCategoriesSet]]:=
	Block[{ids,lcat,catL,inputs,categories},
		ids=GroupBy[Map[{#,ArXivCategoriesPrimary[#]}&,idL],Last->First]//Sow;
		lcat=Map[Length,ids];
		catL=Keys[ids];
		inputs=arXivFeaturesSetInputs[ids,options];
Merge[KeyValueMap[{AssociationThread[Prepend[Keys@inputs,"InIDs"],#2],"Out"->Table[#1,lcat[#1]]}&,Merge[Prepend[Values@inputs,ids],Identity]],Flatten[#,1]&]]


ArXivFeaturesCategoriesSet[catL_List,m_Integer,options:OptionsPattern[ArXivFeaturesCategoriesSet]]:=
	ArXivFeaturesCategoriesSet[Flatten@Map[RandomSample[ArXivIDs[#],UpTo@m]&,catL],options]


ArXivFeaturesCategoriesSet[n_Integer,m_Integer,options:OptionsPattern[ArXivFeaturesCategoriesSet]]:=ArXivFeaturesCategoriesSet[Union@Keys@ArXivTopCategories[n],m,options]


ArXivFeaturesCategoriesSet[catL_List,m_Integer,colorL:{_?ColorQ..},options:OptionsPattern[ArXivFeaturesCategoriesSet]]:=
	Block[{ids,lcat,cats,colorass,inputs,categories},
		ids=Association@Map[#->RandomSample[ArXivIDs[#],UpTo@m]&,catL]//Sow;
		lcat=Map[Length,ids];
		cats=Keys[ids];
		colorass=AssociationThread[catL,colorL];
		inputs=arXivFeaturesSetInputs[ids,options];
Merge[KeyValueMap[{AssociationThread[Prepend[Keys@inputs,"InIDs"],#2],"Out"->Table[#1,lcat[#1]],"Color"->Table[colorass[#1],lcat[#1]]}&,Merge[Prepend[Values@inputs,ids],Identity]],Flatten[#,1]&]]


(* ::Subsubsection::Closed:: *)
(*Features Authors*)


Options[ArXivFeaturesAuthorsNet]=Options[arXivClassifyNet];


ArXivFeaturesAuthorsNet[authorL_List,m_Integer:300,dimL_List:{64,128,32},drop_Real:0.5,rounds_Integer:5,options:OptionsPattern[ArXivFeaturesAuthorsNet]]:=
ArXivFeaturesAuthorsNet[authorL,m,dimL,drop,rounds,options]=
	Block[{train,test,net,netTrain,netAccuracy,netF1,netConfusion},
		{train,test}=ArXivClassifyAuthorsTrainTest[authorL,m,Sequence@@FilterRules[{options},Options[ArXivClassifyAuthorsTrainTest]]](*m is not the number of training examples*);
		net=ArXivClassifyAuthorsNet[authorL,dimL,drop,options];
		netTrain=
			NetTrain[net,train,All,ValidationSet->Scaled[0.1],MaxTrainingRounds->rounds]//Sow;
		{netAccuracy,netF1,netConfusion}=NetMeasurements[netTrain["TrainedNet"],test,{"Accuracy","F1Score","ConfusionMatrixPlot"}];
		AssociationThread[{"Accuracy","F1Score","ConfusionMatrixPlot"},{netAccuracy,netF1,netConfusion}]//Sow;
		NetDelete[netTrain["TrainedNet"],{"Soft","Lin2",
			If[OptionValue["Titles"]&&OptionValue["Abstracts"]&&OptionValue["Introductions"],"Nlin3","Nlin2"]}]]


ArXivFeaturesAuthorsNet[authorL_List,options:OptionsPattern[ArXivFeaturesAuthorsNet]]:=ArXivFeaturesAuthorsNet[authorL,options]=
		ArXivFeaturesAuthorsNet[authorL,300,{64,128,32},0.5,30,options]


Options[ArXivFeaturesAuthorsSet]=Options[arXivFeaturesSetInputs];


ArXivFeaturesAuthorsSet[authorL_List,idL_List,colorL:{_?ColorQ..},options:OptionsPattern[ArXivFeaturesAuthorsSet]]:=
	Block[{ids,laut,auts,colorass,inputs,categories},
		ids=Association@Map[#->Cases[idL,Alternatives@@ArXivAuthorArticles[#]]&,authorL]//Sow;
		laut=Map[Length,ids];
		auts=Keys[ids];
		colorass=AssociationThread[authorL,colorL];
		inputs=arXivFeaturesSetInputs[ids,options];
Merge[KeyValueMap[{AssociationThread[Prepend[Keys@inputs,"InIDs"],#2],"Out"->Table[#1,laut[#1]],"Color"->Table[colorass[#1],laut[#1]]}&,Merge[Prepend[Values@inputs,ids],Identity]],Flatten[#,1]&]]


ArXivFeaturesAuthorsSet[authorL_List,m_Integer,colorL:{_?ColorQ..},options:OptionsPattern[ArXivFeaturesAuthorsSet]]:=
	Block[{ids,lcat,cats,colorass,inputs,categories},
		ids=Association@Map[#->RandomSample[ArXivAuthorArticles[#],UpTo@m]&,authorL]//Sow;
		lcat=Map[Length,ids];
		cats=Keys[ids];
		colorass=AssociationThread[authorL,colorL];
		inputs=arXivFeaturesSetInputs[ids,options];
Merge[KeyValueMap[{AssociationThread[Prepend[Keys@inputs,"InIDs"],#2],"Out"->Table[#1,lcat[#1]],"Color"->Table[colorass[#1],lcat[#1]]}&,Merge[Prepend[Values@inputs,ids],Identity]],Flatten[#,1]&]]


(* ::Subsubsection::Closed:: *)
(*Features Nearest*)


arXivFeaturesNearestBlock[netF_NetGraph,set_Association,k_Integer(*neighbours*)]:=
Block[{lgTest,lstID,featuresInfo,features,featureNearestF,jCat,legColors,assColors},
	jCat=Length@Union@Lookup[set,"Out"];
	lgTest=First@Values@Map[Length,set];
	lstID=Lookup[set,"InIDs"];
	featuresInfo:=Association@Map[#[[1]]->AssociationThread[Rest@Keys@KeyDrop[set,"Color"],Rest[#]]&,Transpose@Values@KeyDrop[set,"Color"]];
	features=Map[netF,featuresInfo];

	featureNearestF=
Map[Take[Part[First@Transpose@#,Flatten@Comap[{PositionSmallest[Last@Transpose@#,k]&},#]],k]&,
GroupBy[Normal@DeleteCases[AssociationThread[Tuples[Keys@features,{2}],MapApply[CosineDistance,Tuples[Values@features,{2}]]],0.],(#[[1,1]]&)->({#[[1,2]],#[[2]]}&)]]]


ArXivFeaturesCategoriesNearest[netF_NetGraph,set_Association,k_Integer(*neighbours*)]:=arXivFeaturesNearestBlock[netF,set,k]


Options[ArXivFeaturesCategoriesNearest]=Options[arXivClassifyNet];


ArXivFeaturesCategoriesNearest[set_Association,k_Integer(*neighbours*),options:OptionsPattern[ArXivFeaturesCategoriesNearest]]:=
	Block[{un=Union@Lookup[set,"Out"],netF},
			netF=If[un==Union@Keys@ArXivTopCategories[Length@un],
				ArXivFeaturesCategoriesNet[Length@un,options],
				ArXivFeaturesCategoriesNet[un,options]];
				arXivFeaturesNearestBlock[netF,set,k]]


ArXivFeaturesAuthorsNearest[netF_NetGraph,set_Association,k_Integer(*neighbours*)]:=arXivFeaturesNearestBlock[netF,set,k]


Options[ArXivFeaturesAuthorsNearest]=Options[arXivClassifyNet];


ArXivFeaturesAuthorsNearest[set_Association,k_Integer(*neighbours*),options:OptionsPattern[ArXivFeaturesAuthorsNearest]]:=
	Block[{netF=ArXivFeaturesAuthorsNet[DeleteDuplicates@Lookup[set,"Out"],options]},
				arXivFeaturesNearestBlock[netF,set,k]]


(* ::Subsection:: *)
(*Cluster*)


(* ::Subsubsection::Closed:: *)
(*Cluster Legend*)


ArXivClusterLegend[n_Integer]:=
	Block[{keys,splitkeys,group,lgr,groupkeys},
		keys=Keys@ArXivTopCategories[n];
		splitkeys=AssociationMap[Reverse,AssociationMap[StringSplit[#,{".","-"}]&,keys]];
		group=GroupBy[Keys@splitkeys,First];
		lgr=Length[group];
		groupkeys=group/.Normal@splitkeys;
		Association@KeyValueMap[#1->Hue[#2]&,Association@Flatten@Map[Thread,MapIndexed[#->N[(#2[[1]]-1+ MapIndexed[#2[[1]]-1&,#]/Length[#])/(Length[Values@groupkeys])](*N[(#2[[1]]+ MapIndexed[#2[[1]]&,#]/Length[#])/(Length[Flatten@Values@groupkeys])]*)&,Values@groupkeys]]]]


ArXivClusterLegend[catL:{_String..},colorL:{_?ColorQ..}]:=
	AssociationThread[catL,colorL]


(*ArXivClusterLegend[authors:{Entity["ArXivAuthor",_]..}]:=
	Block[{keys,colors},
		keys=Map[#["Label"]&,authors];
		colors=Map[#["Color"]&,authors];
		AssociationThread[keys,colors]]*)


ArXivClusterLegend[authors:{Entity["ArXivAuthor",_]..},colorL:{_?ColorQ..}]:=
	AssociationThread[authors,colorL]


(* ::Subsubsection::Closed:: *)
(*Cluster categories Graph*)


Options[ArXivClusterCategoriesGraph]=Join[{"3D"->False},Options[arXivClassifyNet],Options[Graph]];


Options[arXivClusterGraphBlockID]=Join[{"3D"->False},Options[Graph]];


arXivClusterGraphBlockID[netF_NetGraph,set_Association,k_Integer,options:OptionsPattern[arXivClusterGraphBlockID]]:=
Block[{lgTest,listCat,jCat,trueCat,
		trueCol,listCol,legColors,assColors,
		featuresInfo,features,featureNearestF,
		edgesGraph,optionsGraph},
	
	listCat=DeleteDuplicates@Lookup[set,"Out"];
	jCat=Length@Union@listCat;
	trueCat=Union@listCat==Union@Keys[ArXivTopCategories[jCat]];
	
	trueCol=MemberQ[Keys[set],"Color"];
	listCol=If[trueCol,DeleteDuplicates@Lookup[set,"Color"],{}];
	(*
	lstID=Lookup[set,"InIDs"];
*)
															
	featuresInfo=Association@
					Map[(*InIDs*)#[[1]]->
							AssociationThread[Rest@Keys@KeyDrop[set,"Color"],Rest[#]]&,
								Transpose@Values@KeyDrop[set,"Color"]];
	features=Map[netF,featuresInfo];
	
	featureNearestF[i_]:=
		Map[Take[
			Part[First@Transpose@#,
				Flatten@Comap[{PositionSmallest[Last@Transpose@#,i]&},#]]
				,i]&,
				GroupBy[
					Normal@DeleteCases[AssociationThread[
						Tuples[Keys@features,{2}],
						MapApply[CosineDistance,Tuples[Values@features,{2}]]],0.],
					(#[[1,1]]&)->({#[[1,2]],#[[2]]}&)]
					];

	legColors=If[trueCat,ArXivClusterLegend[jCat],ArXivClusterLegend[listCat,listCol]];
	
	assColors=Association@KeyValueMap[#1->Style[#1,legColors[#2]]&,Map[Last,featuresInfo]];
	
	edgesGraph=Flatten@KeyValueMap[Thread[assColors@#1->Map[assColors,#2]]&,featureNearestF[k]];
	
	optionsGraph=Sequence@@FilterRules[Join[{}(*{VertexLabels->Automatic}*),{options}],Options[Graph]];

If[!OptionValue["3D"],
	Graph[edgesGraph,optionsGraph],
	Graph3D[edgesGraph,optionsGraph]]
	]


ArXivClusterCategoriesGraph[netF_NetGraph,set_Association,k_Integer(*neighbours*),options:OptionsPattern[ArXivClusterCategoriesGraph]]:=
	arXivClusterGraphBlockID[netF,set,k,options]



ArXivClusterCategoriesGraph[set_Association,k_Integer(*neighbours*),options:OptionsPattern[ArXivClusterCategoriesGraph]]:=
	Block[{netF=ArXivFeaturesCategoriesNet[Length@Union@Lookup[set,"Out"],Sequence@@FilterRules[{options},Options[arXivClassifyNet]]]},
				arXivClusterGraphBlockID[netF,set,k,Sequence@@FilterRules[{options},Options[arXivClusterGraphBlockID]]]]


(* ::Subsubsection::Closed:: *)
(*Cluster authors graph*)


Options[ArXivClusterAuthorsGraph]=Join[{"3D"->False},Options[arXivClassifyNet],Options[Graph]];


Options[arXivClusterAuthorsGraphBlockID]=Join[{"3D"->False},Options[Graph]];


arXivClusterAuthorsGraphBlockID[netF_NetGraph,set_Association,k_Integer,options:OptionsPattern[arXivClusterAuthorsGraphBlockID]]:=
Block[{listAut,
		trueCol,listCol,legColors,assColors,
		featuresInfo,features,featureNearestF,
		edgesGraph,optionsGraph},
	
	listAut=DeleteDuplicates@Lookup[set,"Out"];
	
	trueCol=MemberQ[Keys[set],"Color"];
	listCol=If[trueCol,DeleteDuplicates@Lookup[set,"Color"],{}];
															
	featuresInfo=Association@
					Map[(*InIDs*)#[[1]]->
							AssociationThread[Rest@Keys@KeyDrop[set,"Color"],Rest[#]]&,
								Transpose@Values@KeyDrop[set,"Color"]];
	features=Map[netF,featuresInfo];
	
	featureNearestF[i_]:=
		Map[Take[
			Part[First@Transpose@#,
				Flatten@Comap[{PositionSmallest[Last@Transpose@#,i]&},#]]
				,i]&,
				GroupBy[
					Normal@DeleteCases[AssociationThread[
						Tuples[Keys@features,{2}],
						MapApply[CosineDistance,Tuples[Values@features,{2}]]],0.],
					(#[[1,1]]&)->({#[[1,2]],#[[2]]}&)]
					];

	legColors=ArXivClusterLegend[listAut,listCol];
	
	assColors=Association@KeyValueMap[#1->Style[#1,legColors[#2]]&,Map[Last,featuresInfo]];
	
	edgesGraph=Flatten@KeyValueMap[Thread[assColors@#1->Map[assColors,#2]]&,featureNearestF[k]];
	
	optionsGraph=Sequence@@FilterRules[Join[{}(*{VertexLabels->Automatic}*),{options}],Options[Graph]];

If[!OptionValue["3D"],
	Graph[edgesGraph,optionsGraph],
	Graph3D[edgesGraph,optionsGraph]]
	]


ArXivClusterAuthorsGraph[netF_NetGraph,set_Association,k_Integer(*neighbours*),options:OptionsPattern[ArXivClusterAuthorsGraph]]:=
	arXivClusterAuthorsGraphBlockID[netF,set,k,options]



ArXivClusterAuthorsGraph[set_Association,k_Integer(*neighbours*),options:OptionsPattern[ArXivClusterAuthorsGraph]]:=
	Block[{netF=ArXivFeaturesAuthorsNet[DeleteDuplicates@Lookup[set,"Out"],Sequence@@FilterRules[{options},Options[arXivClassifyNet]]]},
				arXivClusterAuthorsGraphBlockID[netF,set,k,Sequence@@FilterRules[{options},Options[arXivClusterAuthorsGraphBlockID]]]]


(* ::Subsection::Closed:: *)
(*Further NNs (next release)*)


(* ::Subsubsection:: *)
(*Introductions/formulas/citations embeddings*)


(* ::Subsubsection:: *)
(*Predict date*)


(* ::Subsubsection:: *)
(*Transformer NN classifier*)

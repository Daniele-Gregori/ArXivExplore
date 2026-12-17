(* ::Package:: *)

(* ::Section:: *)
(*0. Package Header*)


(* ::Subsection:: *)
(*Begin Package*)


BeginPackage["DanieleGregori`ArXivExplore`"];


(*BeginPackage["My`ArXivExplore`"];*)


(* ::Subsection::Closed:: *)
(*Main database*)


ArXivDataset::usage = "ArXivDataset[All] returns the whole ArXiv dataset cleaned and ordered by date of first version;
						ArXivDataset[cat] returns only the dataset for a specified primary category 'cat';
						ArXivDataset[[cat,All}] returns the dataset of all articles sharing (as primary or as cross-list) the cateory 'cat'.";
						(*Notice: in the present version all datasets are updated up to June 2024.*)
						


ArXivDatasetLookup::usage = 
"ArXivDatasetLookup[key] returns all the specified values for the key 'key' of the whole ArXiv dataset;
ArXivDatasetLookup[key,subdataset_List] returns all the specified keys of a certain subdataset;
ArXivDatasetLookup[key,cat_String] returns all the specified keys of a the specified primary category 'cat';
ArXivDatasetLookup[key,{cat_String,All}] returns all the specified keys of a the specified primary or cross-list category 'cat'";


ArXivDatasetAggregate::usage = 
"ArXivDatasetAggregate[prefix_String] aggregates all primary categories with a given prefix;
ArXivDatasetAggregate[{prefix_String,All}] aggregates all primary or cross-list categories with a given prefix.";


ArXivDatasetKeys::usage = "ArXivDatasetKeys returns all possible database keys";


(* ::Subsection::Closed:: *)
(*Categories*)


ArXivCategories::usage = 
"ArXivCategories[id] returns all the categories of a given id, searching in the whole ArXiv dataset;
ArXivCategories[id,cat] returns all the categories of a given id, from the ArXiv subdataset of the given category.";


ArXivCategoriesID::usage = 
"ArXivCategoriesID[All] returns all categories, associated with their id, on all ArXiv;
ArXivCategoriesID[cat] returns all categories of a given category 'cat', associated with their id.";


ArXivCategoriesPrimary::usage = 
"ArXivCategoriesPrimary[id] returns the all primary categories of a given id, searching in the whole ArXiv dataset;
ArXivCategoriesPrimary[id,cat] returns the all primary categories of a given id, from the ArXiv subdataset of the given category.";


ArXivCategoriesTop::usage = 
"ArXivCategoriesTop[All] returns a ranking of all primary categories, in terms of their corresponding total articles;
ArXivCategoriesTop[cutoff] returns only the first 'cutoff' most popular primary categories, with the number of corresponding articles.";


ArXivCategoriesLegend::usage = "ArXivCategoriesLegend[cat_String] associates each primary category name with its fulldescription.";


ArXivCategoriesUnion::usage = "arXivCategoriesUnion returns all possible categories";


(*arXivCategoriesAssoc;*)


(* ::Subsection::Closed:: *)
(*T EX scraping*)


ArXivTeXDocument::usage = "ArXivTeXDocument[id] scrapes the TeX source of a given article id.";


ArXivTeXSections::usage = "ArXivTeXSections[id] scrapes from the TeX source the sections of a given article id.";


ArXivTeXIntroduction::usage = "ArXivTeXIntroduction[id] scrapes from the TeX source the introduction section of a given article id.";


(*arXivTeXBeginEnd;*)


(*arXivTeXPartVisualize;*)


ArXivTeXFormulae::usage = 
"ArXivTeXFormulae[tex] scrapes from source TeX 'tex' all formulae and returns an association with each type;
ArXivTeXFormulae[tex,wordeq] scrapes from source TeX 'tex' the formulae only of a given type 'wordeq'.";


(* ::Subsection::Closed:: *)
(*Citations*)


ArXivCitationsTotal::usage = 
"ArXivCitationsTotal[id_String] returns the total citations of a given article id;
ArXivCitationsTotal[articles_List] returns the total citations of a given id list 'articles'.";


ArXivCitationsIDs::usage = "ArXivCitationsIDs[id_String] returns all articles - given by their ids - citing a given article id";


ArXivCitationsAuthor::usage = 
"ArXivCitationsAuthor[author] returns all pairs of ids of which the first is an article of a given author - on all ArXiv - and the last is another paper that cites it;
ArXivCitationsAuthor[author,cat] returns all pairs of ids of which the first is an article of a given author - in category 'cat' - and the last is another paper that cites it;
ArXivCitationsAuthor[authorL_List,cat] returns all pairs of ids of which the first is an article of a given list of authors 'authorL' - in category 'cat' - and the last is another paper that cites it;
ArXivCitationsAuthor[authorL_List,catL_List] returns all pairs of ids of which the first is an article of a given the two lists 'doubleL' - the first made of author names and the second of corresponding categories - and the last is another paper that cites it.";


ArXivCitationsAuthorGraph::usage = 
"ArXivCitationsAuthorGraph[author_String,cat_] returns a citation graph of a given author in a given category 'cat';
ArXivCitationsAuthorGraph[authorL_List,cat_] returns a citation graph of a given author list 'authorL' in a given category 'cat';
ArXivCitationsAuthorGraph[authorL_List,catL_List] returns a citation graph of a given the two lists 'doubleL' - the first made of author names and the second of corresponding categories.";


(* ::Subsection:: *)
(*Main data*)


(* ::Subsubsection::Closed:: *)
(*Articles*)


ArXivArticles::usage = "ArXivArticles[id] returns all article dataset items of a given article id or list of ids.";


(* ::Subsubsection::Closed:: *)
(*IDs*)


ArXivIDs::usage = 
"ArXivIDs[All] returns all article ids on ArXiv;
ArXivIDs[cat_String] returns all article ids of a given primary category 'cat' on ArXiv;
ArXivIDs[{cat_String,All}] returns all article ids of a given primary or cross-list category 'cat' on ArXiv.";


(* ::Subsubsection::Closed:: *)
(*Titles*)


ArXivTitles::usage = 
"ArXivTitles[id] returns all the titles of a given article id, searching in the whole ArXiv dataset;
ArXivTitles[id,cat] returns all the titles of a given article id, from the ArXiv subdataset of the given category.";


ArXivTitlesID::usage = 
"ArXivTitlesID[All] returns all titles on all ArXiv, associated with their id;
ArXivTitlesID[cat] returns all titles of a given category 'cat', associated with their id.";


(* ::Subsubsection::Closed:: *)
(*Abstracts*)


ArXivAbstracts::usage = 
"ArXivAbstracts[id] returns all the abstracts of a given article id, searching in the whole ArXiv dataset;
ArXivAbstracts[id,cat] returns all the abstracts of a given article id, from the ArXiv subdataset of the given category.";


ArXivAbstractsID::usage = 
"ArXivAbstractsID[All] returns all abstracts on all ArXiv, associated with their id;
ArXivAbstractsID[cat] returns all abstracts of a given category 'cat', associated with their id.";


(* ::Subsubsection::Closed:: *)
(*Versions*)


ArXivVersions::usage = 
"ArXivVersions[id] returns all the versions of a given article id, searching in the whole ArXiv dataset;
ArXivVersions[id,cat] returns all the versions of a given article id, from the ArXiv subdataset of the given category.";


ArXivVersionsID::usage=
"ArXivVersionsID[All] returns all versions on all ArXiv, associated with their id;
ArXivVersionsID[cat] returns all versions of a given category 'cat', associated with their id.";


ArXivVersionsFirstID::usage = 
"ArXivVersionsFirstID[All] returns all first versions dates on all ArXiv, associated with their id;
ArXivVersionsFirstID[cat] returns all first versions dates of a given category 'cat', associated with their id.";


ArXivDatesID::usage =
"ArXivDatesID[cat,int] returns an association between all article ids of a given category 'cat' and their dates in time resolution 'int'.";


(*ArXivVersions::usage = "ArXivVersions[category] returns all article versions of a given primary category.";*)


(*ArXivVersionFirstDate::usage = "ArXivVersionFirstDate[idmcategory] returns the first article versions of a given id in a given primary category.";*)


(* ::Subsubsection::Closed:: *)
(*Authors*)


(*double author list to fix*)


ArXivAuthors::usage = 
"ArXivAuthors[id] returns the authors (appropriately cleaned) of a given article id, searching on all ArXiv;
ArXivAuthors[id,cat] returns the authors (appropriately cleaned) of a given article id, searching only in the category 'cat'.";


ArXivAuthorsID::usage=
"ArXivAuthorsID[All] returns all authors (appropriately cleaned) on all ArXiv;
ArXivAuthorsID[cat] returns all authors (appropriately cleaned) of a given category.";


ArXivAuthorsTop::usage = 
"ArXivAuthorsTop[npapers,All] returns all most prolific authors on all ArXiv, with more than 'npapers' papers;
ArXivAuthorsTop[npapers,cat] returns all most prolific authors in a given category 'cat', with more than 'npapers' papers.";


ArXivArticlesAuthor::usage = 
"ArXivArticlesAuthor[author_String] returns all articles of a given author, searching on all ArXiv;
ArXivArticlesAuthor[author_String,cat] returns all articles of a given author, searching only in a given category 'cat';
ArXivArticlesAuthor[authorL_List,cat] returns all articles of a given author, with possible names given as a list 'authorL', searching only in a given category 'cat';
ArXivArticlesAuthor[author_String,cat] returns all articles of a given author searching in all categories of the list 'catL';
ArXivArticlesAuthor[authorL_List,catL_List] returns all articles of a given author, with possible names given as a list 'authorL', searching in each category of the list 'catL'.";


(* ::Subsection:: *)
(*Word statistics*)


(* ::Subsubsection::Closed:: *)
(*Total*)


(*to improve*)


ArXivArticlesTrend::usage =
"ArXivArticlesTrend[cat,int] returns an association with the total new articles submissions in the category 'cat' for each time period of resolution 'int'.";


(*ArXivArticlesCount::usage = 
"ArXivArticlesCount[All,int] returns a TimeSeries of a given resolution 'int', counting all new articles submissions on all ArXiv;
ArXivArticlesCount[cat,int] returns a TimeSeries of a given resolution 'int', counting all new articles submissions in the category 'cat'.";*)


(* ::Subsubsection::Closed:: *)
(*Cleaned titles/abstracts*)


ArXivTitlesCleanID::usage =
"ArXivTitlesCleanID[cat] returns an association between all cleaned titles in a given category 'cat' associated and their respective ids.";
ArXivTitlesCleanDated::usage =
"ArXivTitlesCleanDated[cat,int] returns an association between all cleaned titles in a given category 'cat' associated and their respective dates.";


ArXivAbstractsCleanID::usage =
"ArXivAbstractsCleanID[cat] returns an association between all cleaned abstracts in a given category 'cat' associated and their respective ids.";
ArXivAbstractsCleanDated::usage =
"ArXivAbstractsCleanDated[cat,int] returns an association between all cleaned abstracts in a given category 'cat' associated and their respective dates.";


(* ::Subsubsection::Closed:: *)
(*Single words*)


ArXivTitlesWordID::usage =
"ArXivTitlesWordID[cat_,word_String] returns all cleaned titles in which a 'word' appears, associated with their article ids";
ArXivAbstractsWordID::usage =
"ArXivAbstractsWordID[cat_,word_String] returns all cleaned abstracts in which a 'word' appears, associated with their article ids";


ArXivTitlesWordDated::usage =
"ArXivTitlesWordDated[cat_,word_String] returns all cleaned titles in which a 'word' appears, associated with their dates";
ArXivAbstractsWordDated::usage =
"ArXivAbstractsWordDated[cat_,word_String] returns all cleaned abstracts in which a 'word' appears, associated with their dates";


ArXivTitlesWordTrend::usage=
"ArXivTitlesWordTrend[cat,word_String,int_:\"Month\"] returns all total title words 'word', associated with their dates of time resolutions 'int'.";
ArXivAbstractsWordTrend::usage=
"ArXivAbstractsWordTrend[cat,word_String,int_:\"Month\"] returns all total abstract words 'word', associated with their dates of time resolutions 'int'.";


(* ::Subsubsection::Closed:: *)
(*Neighbour words*)


ArXivTitlesWordNeighboursID::usage =
"ArXivTitlesWordNeighboursID[cat,n_Integer:2] returns all 'n'-neighbour words in cleaned titles of a given category 'cat', as an association with their ids;
ArXivTitlesWordNeighboursID[cat,wordNeigh_String] returns all cleaned titles where the word neighbour combination 'wordNeigh' appears, in a given category 'cat', as an association with their ids.";
ArXivTitlesWordNeighboursDated::usage=
"ArXivTitlesWordNeighboursDated[cat,n_Integer,int_:\"Month\"] returns all 'n'-neighbour words in cleaned titles of a given category 'cat', as an association with its date strings of resolution 'int'.";
ArXivTitlesWordNeighboursTop::usage=
"ArXivTitlesWordNeighboursTop[cat,n_Integer:2,cut_Integer] returns all most frequent ever 'n'-neighbour words in cleaned titles of a given category 'cat', up to a cut-off 'cut'.";


ArXivAbstractsWordNeighboursID::usage =
"ArXivAbstractsWordNeighboursID[cat,n_Integer:2] returns all 'n'-neighbour words in cleaned abstracts of a given category 'cat', as an association with their ids.";
ArXivAbstractsWordNeighboursDated::usage=
"ArXivAbstractsWordNeighboursDated[cat,n_Integer,int_:\"Month\"] returns all 'n'-neighbour words in cleaned abstracts of a given category 'cat', as an association with its dates of resolution 'int'.";
ArXivAbstractsWordNeighboursTop::usage=
"ArXivAbstractsWordNeighboursTop[cat,n_Integer:2,cut_Integer:100] returns all most frequent ever 'n'-neighbour words in cleaned abstracts of a given category 'cat', up to a cut-off 'cut'.";


ArXivTitlesWordNeighboursTrend::usage =
"ArXivTitlesWordNeighboursTrend[cat,n_Integer:2,cut_Integer:10000,int_:\"Month\"] returns all most frequent 'n'-neighbour words in cleaned titles of a given category 'cat', as an association with its dates of resolution 'int', up to a cut-off 'cut';
ArXivTitlesWordNeighboursTrend[cat,wordNeigh_String,cut_Integer:10000,int:\"Month\"] returns all total occurences of neighbour words 'wordNeigh' in titles of a given category 'cat', as an association with its dates of resolution 'int', using a cut-off 'cut'.";

ArXivAbstractsWordNeighboursTrend::usage =
"ArXivAbstractsWordNeighboursTrend[cat,n_Integer:2,cut_Integer:100,int_:\"Month\"] returns all most frequent 'n'-neighbour words in cleaned abstracts of a given category 'cat', as an association with its dates of resolution 'int', up to a cut-off 'cut';
ArXivAbstractsWordNeighboursTrend[cat,wordNeigh_String,cut_Integer:100,int_:\"Month\"] all total occurences of neighbour words 'wordNeigh' in abstracts of a given category 'cat', as an association with its dates of resolution 'int', using a cut-off 'cut'.";


(* ::Subsubsection::Closed:: *)
(*Combinations words*)


ArXivTitlesWordCombinationID::usage = 
"ArXivTitlesWordCombinationID[cat,wordComb_And,int_:\"Month\"] returns all cleaned titles where the combination of words 'wordComb' appears, associated with their article ids.";


ArXivAbstractsWordCombinationID::usage =
"ArXivAbstractsWordCombinationID[cat,wordComb_And,int_:\"Month\"] returns all cleaned abstracts where the combination of words 'wordComb' appears, associated with their article ids.";


ArXivTitlesWordCombinationDated::usage = 
"ArXivTitlesWordCombinationDated[cat,wordComb_And,int_:\"Month\"] returns all cleaned titles where the combination of words 'wordComb' appears, associated with their dates of time resolutions 'int'.";


ArXivAbstractsWordCombinationDated::usage =
"ArXivAbstractsWordCombinationDated[cat,wordComb_And,int_:\"Month\"] returns all cleaned abstracts where the combination of words 'wordComb' appears, associated with their dates of time resolutions 'int'.";


ArXivTitlesWordCombinationTrend::usage = 
"ArXivTitlesWordCombinationTrend[cat,wordComb_And,int_:\"Month\"] returns all total combinations of title words 'wordComb', associated with their dates of time resolutions 'int'.";


ArXivAbstractsWordCombinationTrend::usage = 
"ArXivAbstractsWordCombinationTrend[cat,wordComb_And,int_:\"Month\"] returns all total combinations of abstract words 'wordComb', associated with their dates of time resolutions 'int'.";


(* ::Subsubsection::Closed:: *)
(*Top and search*)


ArXivTitlesWordsTop::usage = 
"ArXivTitlesWordsTop[cat,cutoff_Integer] returns an association with all first 'cutoff' most popular title words and their number of occurrences in a given category 'cat'.";
ArXivAbstractsWordsTop::usage = 
"ArXivAbstractsWordsTop[cat,cutoff_Integer] returns an association with all first 'cutoff' most popular abstract words and their number of occurrences in a given category 'cat'.";


ArXivTitlesWordSearch::usage = 
"ArXivTitlesWordSearch[word,cat] returns the ranking of the word among all most popular title words in a given category 'cat', with also its number of occurences.";
ArXivAbstractsWordSearch::usage = 
"ArXivAbstractsWordSearch[word,cat] returns the ranking of the word among all most popular abstract words in a given category 'cat', with also its number of occurences.";


ArXivTitlesWordNeighboursSearch::usage =
"ArXivTitlesWordNeighboursSearch[wordNeigh,cat] returns the ranking of the word neighbours 'wordNeigh' among all most popular title words in a given category 'cat', with also its number of occurences.";
ArXivAbstractsWordNeighboursSearch::usage = 
"ArXivAbstractsWordNeighboursSearch[word,cat] returns the ranking of the word neighbours 'wordNeigh' among all most popular abstract words in a given category 'cat', with also its number of occurences.";


(* ::Subsubsection::Closed:: *)
(*Word citations*)


(*ArXivTitlesWordCitationTrend::usage = 
"ArXivTitlesWordCitationTrend[cat_,word_,int_:\"Month\"] returns a list of rules with the total citations every time period 'int' (with date as string) of every article in category 'cat' having in the (cleaned) title a given word.";*)


ArXivTitlesWordCitationID::usage=
"ArXivTitlesWordCitationID[cat,word] returns all total citations of all articles containing a certain 'word', in category 'cat', associated with their ids.";


ArXivTitlesWordNeighboursCitationID::usage=
"ArXivTitlesWordNeighboursCitationID[cat,wordNeigh] returns all total citations of all articles containing a certain word neighbour 'wordNeigh', in category 'cat', associated with their ids.";


(* ::Subsubsection::Closed:: *)
(*WordCloud video (to update)*)


(*below to update*)


(*ArXivTitlesWordCloudVideo::usage = 
"ArXivTitlesWordCloudVideo[cat,int_:\"Month\"] creates a video of wordclouds of title words in a given category 'cat', over all time with resolution 'int'.";*)


(* ::Subsection::Closed:: *)
(*ArXiv Plot*)


ArXivPlot::usage=
"ArXivPlot[All,cat,int_:\"Month\"] makes a DateListPlot of all total article submissions in category 'cat', with time resolution 'int';
ArXivPlot[word_String,cat,\"Titles\",int_:\"Month\"] makes a DateListPlot of the share of popularity of a title word 'word' in category 'cat', with time resolution 'int';
ArXivPlot[word_String,cat,\"Abstracts\",int_:\"Month\"] makes a DateListPlot of the share of popularity of a abstract
ArXivPlot[wordL_List,cat,\"Titles\",int_:\"Month\",cut_Integer] makes a DateListPlot of the share of popularity of the title words list 'wordL' in category 'cat', with time resolution 'int'; word 'word' in category 'cat', with time resolution 'int' and cutoff 'cut';
ArXivPlot[wordL_List,cat,\"Abstracts\",int_:\"Month\",cut_Integer] makes a DateListPlot of the share of popularity of the abstract words list 'wordL' in category 'cat', with time resolution 'int'; word 'word' in category 'cat', with time resolution 'int' and cutoff 'cut'.";


(* ::Subsection:: *)
(*Neural networks*)


(* ::Subsubsection::Closed:: *)
(*Vocabularies*)


ArXivTitlesVocabulary::usage = 
"ArXivTitlesVocabulary[cut_Integer] gives the word vocabulary of all (cleaned) titles of the 'cut' most frequent categories;
ArXivTitlesVocabulary[catL_List] gives the word vocabulary of all (cleaned) titles of the list of categories 'catL'.";


ArXivAbstractsVocabulary::usage = 
"ArXivAbstractsVocabulary[cut_Integer] gives the word vocabulary of all (cleaned) abstracts of the 'cut' most frequent categories;
ArXivAbstractsVocabulary[catL_List] gives the word vocabulary of all (cleaned) abstracts of the list of categories 'catL'.";


(* ::Subsubsection::Closed:: *)
(*Category Classifier*)


ArXivClassifyCategoryNet::usage = 
"ArXivClassifyCategoryNet[cut_Integer,dim_Integer,drop] gives a net classifying the 'cut' most frequent categories, embedding titles and abstracts in dimension 'dim', with dropout ratio 'drop';
ArXivClassifyCategoryNet[catL_List,dim_Integer,drop] gives a net classifying the 'catL' list of categories, embedding titles and abstracts in dimension 'dim', with dropout ratio 'drop';
ArXivClassifyCategoryNet[catL_List,dim_List,drop] gives a net classifying the 'catL' list of categories, embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], catenate them and later pass them into a linear layer with dimension dim[[3]], with dropout ratio 'drop'.";


ArXivClassifyCategoryTrainTest::usage = 
"ArXivClassifyCategoryTrainTest[cut_Integer,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoryNet[cut,dim,drop] classifying the 'cut' most frequent categories, using up to 'nids' random articles in each category;
ArXivClassifyCategoryTrainTest[catL_List,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoryNet[catL,dim,drop] classifying the 'catL' list of categories, using up to 'nids' random articles in each category.";


(* ::Subsubsection::Closed:: *)
(*Author Classifier*)


ArXivClassifyAuthorNet::usage = 
"ArXivClassifyAuthorNet[authorL_List,cat,dim_Integer,drop] gives a net classifying the 'authorL' list of authors in the same category 'cat', embedding titles and abstracts in dimension 'dim', with dropout ratio 'drop';
ArXivClassifyAuthorNet[authorL_List,cat,dim_List,drop] gives a net classifying the 'authorL' list of authors in the same category 'cat', embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], catenate them and later passing them into a linear layer with dimension dim[[3]], with dropout ratio 'drop';
ArXivClassifyAuthorNet[authorL_List,catL_List,dim_List,drop] gives a net classifying the 'authorL' list of authors in categories given by 'catL' list, embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], catenate them and later passing them into a linear layer with dimension dim[[3]], with dropout ratio 'drop'.";


ArXivClassifyAuthorTrainTest::usage = 
"ArXivClassifyAuthorTrainTest[authorL_List,cat,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoryNet[authorL,dim,drop] classifying the 'authorL' list of authors in the same category 'cat', using up to 'nids' random articles each;
ArXivClassifyAuthorTrainTest[authorL_List,catL_List,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoryNet[authorL,dim,drop] classifying the 'authorL' list of authors, in the categories given by the list 'catL', using up to 'nids' random articles each.";


(* ::Subsection::Closed:: *)
(*LLM*)


(*ArXivLLMConceptDefine;ArXivDefineConcept;*)
(*ArXivLLMAuthorReport;ArXivReportAuthor;*)
(*we want to use aso FindTextualAnswer*)


(*use just simgle word and add criterion "MostRecent" or "MostCitations"*)


ArXivExplainConcept::usage =
"ArXivExplainConcept[concept_String,id_String] explains 'concept' given an article id;
ArXivExplainConcept[concept_String,idL_List] explains 'concept' given an articles list 'idL'.";


ArXivExplainAuthor::usage =
"ArXivExplainAuthor[author_String] explains the work of an 'author';
ArXivExplainAuthor[author_String,cat_] explains the work of an 'author' in category 'cat';
ArXivExplainAuthor[authorL_List] explains the work of an author whose possible names are the list 'authorL'.;
ArXivExplainAuthor[authorL_List,catL_List] the two lists 'doubleL' - the first made of author names and the second of corresponding categories.";


(* ::Subsection:: *)
(*End public Header*)


Begin["DanieleGregori`Private`"];


(*Begin["My`Private`"];*)


(* ::Section:: *)
(*1. ArXiv main database*)


(* ::Subsection:: *)
(*Dataset from Kaggle (optional)*)


(* ::Subsubsection::Closed:: *)
(*Dataset Kaggle download*)


(*only when new download from Kaggle is made:*)
(*you need a Kaggle account*)


(*dirDatabase=FileNameJoin[{StringDelete[NotebookDirectory[],"Kernel"~~_~~EndOfString],"Assets"}];*)


(*datasetFull=Block[{rawDbText,rawDb},
					rawDbText=Import[FileNameJoin[{dirDatabase,"arxiv-metadata-oai-snapshot.json"}],"Text"]//EchoTiming;
					rawDb=StringJoin["{\"id\":",#]&/@StringSplit[rawDbText,"{\"id\":"]//EchoTiming;
					ParallelMap[Interpreter["JSON"],rawDb]//EchoTiming];
					
Export[FileNameJoin[{dirDatabase,"arxiv-database.json"}],datasetFull]//EchoTiming;*)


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


(*Export[FileNameJoin[{dirDatabase,"arxiv-database.json"}],ArXivDataset[All]]//EchoTiming;*)


(*datasetDateObjects[All]=KeySort@Merge[Rule@@@Transpose[{dateObjects,datasetDuplicateFree}],Identity];
arXivDatasetDated[All]["Day"]=datasetDateObjects[All];
arXivDatasetDated[All]["Month"]=Map[Flatten[#,1]&,Merge[KeyValueMap[DateObject@Drop[First[#1],-1]->#2&,datasetDateObjects[All]],Identity]];
arXivDatasetDated[All]["Year"]=Map[Flatten[#,1]&,Merge[KeyValueMap[DateObject@Drop[First[#1],-2]->#2&,datasetDateObjects[All]],Identity]];*)


(* ::Subsection:: *)
(*Dataset cleaned import*)


(* ::Subsubsection::Closed:: *)
(*Dataset local import*)


dirDatabase=FileNameJoin[{StringDelete[NotebookDirectory[],"Kernel"~~_~~EndOfString],"Assets"}];


datasetLocal=Import[First@Flatten@StringCases[FileNames["*",dirDatabase],__~~"arxiv-database.json"],"JSON"](*//EchoTiming*);


(*with format json it takes just a bit more than 1 minute*)


(* ::Subsubsection::Closed:: *)
(*Dataset WolframCloud import*)


(*it can take me up to 1 hour to upload*)


(*CloudPut[ArXivDataset[All],"arxiv-database",Permissions->"Public"]//EchoTiming;*)


(*it can take me around 15 minutes do download*)


(* ::Input:: *)
(*(*databaseGet=CloudGet["https://www.wolframcloud.com/obj/dangregori/arxiv-database"]//EchoTiming;*)*)


(* ::Subsubsection::Closed:: *)
(*Dataset setting*)


If[ 
   (datasetLocal=!=$Failed&&ValueQ[datasetLocal])(*//EchoFunction["local imp: ",#&]*),
   
    ArXivDataset[All]=datasetLocal,
    
    ArXivDataset[All]=CloudGet["https://www.wolframcloud.com/obj/dangregori/arxiv-database"]//EchoFunction["cloud imp: ", (#=!=$Failed&&ValueQ[#])&](*;
                      Export[FileNameJoin[{dirDatabase,"arxiv-database.json"}],ArXivDataset[All],"JSON"]*)];


(* ::Subsubsection::Closed:: *)
(*Dataset dates*)


(*the following dateObjects takes long, about 1 minute*) 
(*it would be more clever to compute just the needed dateobjects and then distribute them*)


(*dateObjects=Block[{assMonths},
					assMonths=<|"Jan"->1,"Feb"->2,"Mar"->3,"Apr"->4,"May"->5,"Jun"->6,"Jul"->7,"Aug"->8,"Sep"->9,"Oct"->10,"Nov"->11,"Dec"->12|>;
					Map[DateObject@Reverse@
					ToExpression@MapAt[
					assMonths[#]&,
							StringSplit[StringDrop[StringDrop[
										Lookup[First@Lookup[#,"versions"],"created"]
																,5],-12]],
										{2}]&,
												ArXivDataset[All]]](*//EchoTiming*);*)


(*dateObjects takes half the time*)


(*it can be redundant with arXivVersionsFirstDate later*)


dateStrings=Block[{assMonths},
					assMonths=<|"Jan"->1,"Feb"->2,"Mar"->3,"Apr"->4,"May"->5,"Jun"->6,"Jul"->7,"Aug"->8,"Sep"->9,"Oct"->10,"Nov"->11,"Dec"->12|>;
					Map[Reverse@
					ToExpression@MapAt[
					assMonths[#]&,
							StringSplit[StringDrop[StringDrop[
										Lookup[First@Lookup[#,"versions"],"created"]
																,5],-12]],
										{2}]&,
												ArXivDataset[All]]];


dateObjects=Map[DateObject,dateStrings];


(*(possibly redundant)*)


datasetDateObjects[All]=KeySort@Merge[Rule@@@Transpose[{dateObjects,ArXivDataset[All]}],Identity];
arXivDatasetDated[All]["Day"]=datasetDateObjects[All];
arXivDatasetDated[All]["Month"]=Map[Flatten[#,1]&,Merge[KeyValueMap[DateObject@Drop[First[#1],-1]->#2&,datasetDateObjects[All]],Identity]];
arXivDatasetDated[All]["Year"]=Map[Flatten[#,1]&,Merge[KeyValueMap[DateObject@Drop[First[#1],-2]->#2&,datasetDateObjects[All]],Identity]];


(* ::Section:: *)
(*2. Scraping extra data*)


(* ::Subsection:: *)
(*T EX source files *)


(* ::Subsubsection::Closed:: *)
(*T EX import*)


linksTeXFunc[id_]:="https://arxiv.org/e-print/"<>id
importTeX[id_]:=Import[linksTeXFunc[id],"Text"]
importTeXDoc[id_]:=StringCases[importTeX[id],"\\begin{document}"~~__~~"\\end{document}"][[1]]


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


(* ::Subsection::Closed:: *)
(*Introduction extraction*)


(*about 10% success, can improve*)


(* ::Input::Initialization:: *)
ArXivTeXIntroduction[id_]:=(*to improve, it does not always work*)
Block[{
tex,texDoc,
sections,sectionsAlternative,sectionNone,
casesIntro,casesIntroAlter(*obsolete*),
ifSplitF,
tryCases,trySecond},

texDoc=Enclose@ConfirmQuiet[importTeXDoc[id],Part::partw];

tex=If[!FailureQ[texDoc],texDoc,importTeX[id]];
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
	{word,{"equation","align","aligned","gather","equation*","align*","aligned*","gather*"}}](*,
{"\\be"->StringCases[ArXivTeXDocument[id],Shortest["\\be"~~__~~"\\ee"]],
"\\bea"->StringCases[ArXivTeXDocument[id],Shortest["\\bea"~~__~~"\\eea"]],
"\\ba"->StringCases[ArXivTeXDocument[id],Shortest["\\ba"~~__~~"\\ea"]]}*)],
HoldPattern[_String->{}]]


(* ::Subsection::Closed:: *)
(*Citations*)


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


ArXivCitationsTotal[articles_List,field_:"citationCount"]:=
		KeyValueMap[{#1,Lookup[#2,field]}&,
			Association@(*EchoFunction["missing data for id: ",Keys@Complement[Normal@apiCitationsFullGlob[articles],#]&]@*)
							DeleteCases[Normal@apiCitationsFull[articles,field],
										HoldPattern[_String->_Symbol]]]


ArXivCitationsTotal[id_String,field_:"citationCount"]:=
		ArXivCitationsTotal[{id},field]


ArXivCitationsIDs[id_String]:=
DeleteMissing@apiCitationsIDs[Flatten@Map[Lookup[#,"paperId"]&,Lookup[apiCitationsFull[{id},"citations"],"citations"]]]


ArXivCitationsAuthor[author_String,cat___]:=ArXivCitationsAuthor[author,cat]=Block[{part,list1,listc},
part=Partition[Flatten@Values@ArXivArticlesAuthor[author,cat],UpTo[8]];
list1=Quiet@
Flatten[Sow@MapIndexed[Monitor[Table[(Pause[3];(i->ArXivCitationsIDs[i])),{i,#}],ProgressIndicator[First[#2]/(Length[part])]]&,part],1];
listc=ReplaceAll[List@@@
	DeleteCases[list1,HoldPattern[_String->_DeleteMissing]],
		{s_String,l_List?(MemberQ[#,_Lookup]&)}:>{s,DeleteCases[l,_Lookup]}];
Flatten[Map[Thread[Table[#[[1]],Length[#[[2]]]]->#[[2]]]&,listc]]]
ArXivCitationsAuthor[authorL_List,cat___]:=Flatten@Map[ArXivCitationsAuthor[#,cat]&,authorL]
ArXivCitationsAuthor[authorL_List,catL_List]:=Flatten@MapThread[ArXivCitationsAuthor[#1,#2]&,{authorL,catL}]


ArXivCitationsAuthorGraph[author_String,cat___]:=
Graph[EchoFunction["total citations",Length]@ArXivCitationsAuthor[author,cat],VertexLabels->Placed[Automatic,Tooltip]]
ArXivCitationsAuthorGraph[authorL_List,cat___]:=
Graph[EchoFunction["total citations",Length]@Flatten@Map[ArXivCitationsAuthor[#,cat]&,authorL],VertexLabels->Placed[Automatic,Tooltip]]
ArXivCitationsAuthorGraph[authorL_List,catL_List]:=
Graph[EchoFunction["total citations",Length]@Flatten@MapThread[ArXivCitationsAuthor[#1,#2]&,{authorL,catL}],VertexLabels->Placed[Automatic,Tooltip]]


(* ::Subsection::Closed:: *)
(*API new articles (for next release)*)


(*to do*)
(*ArXivNewArticles[]*)


(* ::Section:: *)
(*3. Main data functionality*)


(* ::Subsection:: *)
(*Dataset lookup utilities*)


(* ::Subsubsection::Closed:: *)
(*Dataset lookup (I)*)


datasetKeys=Flatten@Union[Keys/@ArXivDataset[All]];


ArXivDatasetKeys=datasetKeys;


(*Clear[ArXivDatasetLookup]*)
ArXivDatasetLookup[key_String]/;MemberQ[datasetKeys,key]:=ArXivDatasetLookup[key]=Cases[ArXivDataset[All],(key->term_):>term,{2}]
ArXivDatasetLookup[key_String,subds_List]/;MemberQ[datasetKeys,key]:=ArXivDatasetLookup[key,subds]=Cases[subds,(key->term_):>term,{2}]


(* ::Subsubsection:: *)
(*IDs*)


(*maybe ArXivDatasetItem better set as function*)


arXivIDsAssoc[All]:=arXivIDsAssoc[All]=arXivIDsAssoc[]=ArXivDatasetLookup["id"];


arXivDatasetItem=AssociationThread[arXivIDsAssoc[All],ArXivDataset[All]];


ArXivArticles[id_String]:=arXivDatasetItem[id]


ArXivArticles[ids_List]:=Lookup[arXivDatasetItem,ids]


(* ::Subsubsection:: *)
(*Categories and Dataset lookup (II)*)


arXivCategoriesAssoc[All]:=arXivCategoriesAssoc[All]=
AssociationThread[ArXivDatasetLookup["id"],StringSplit[#," "]&/@ArXivDatasetLookup["categories"]];
ArXivCategories[id_String,All]:=Lookup[arXivCategoriesAssoc[All],id]
ArXivCategories[id_String]:=ArXivCategories[id,All]


arXivCategoriesPrimaryAssoc[All]:=arXivCategoriesPrimaryAssoc[All]=
									Map[First,arXivCategoriesAssoc[All]];
ArXivCategoriesPrimary[id_String]:=Lookup[arXivCategoriesPrimaryAssoc[All],id]


categoriesUnion=Union@Flatten[ArXivDatasetLookup["categories"]];

arXivCategoriesUnion=Union[Flatten[StringSplit/@categoriesUnion]];

ArXivCategoriesUnion=arXivCategoriesUnion;

ArXivCategoriesLegend=AssociationThread[arXivCategoriesUnion,
										{"Accelerator Physics", "Adaptation and Self-Organizing systems", "Algebraic Geometry", "MAYBE Adaptation and Self-Organizing Science", "Astrophysics", "Cosmology and Nongalactic Astrophysics", "Earth and Planetary Astrophysics", "Astrophysics of Galaxies", "High Energy Astrophysical Phenomena", "Instrumentation and Methods for Astrophysics", "Solar and Stellar Astrophysics", "MAYBE Atomic Physics", "MAYBE Bayesian Analysis", "MAYBE Chaotic Dynamics", "MAYBE Chemical Physics", "MAYBE Computation and Language", "MAYBE Comp Gases", "Condensed Matter", "Disordered Systems and Neural Networks", "Mesoscale and Nanoscale Physics", "Materials Science", "Other Condensed Matter", "Quantum Gases", "Soft Condensed Matter", "Statistical Mechanics", "Strongly Correlated Electrons", "Superconductivity", "Artificial Intelligence", "Hardware Architecture", "Computational Complexity", "Computational Engineering, Finance, and Science", "Computational Geometry", "Computation and Language", "Cryptography and Security", "Computer Vision and Pattern Recognition", "Computers and Society", "Databases", "Distributed, Parallel, and Cluster Computing", "Digital Libraries", "Discrete Mathematics", "Data Structures and Algorithms", "Emerging Technologies", "Formal Languages and Automata Theory", "General Literature", "Graphics", "Computer Science and Game Theory", "Human-Computer Interaction", "Information Retrieval", "Information Theory", "Machine Learning", "Logic in Computer Science", "Multiagent Systems", "Multimedia", "Mathematical Software", "Numerical Analysis", "Neural and Evolutionary Computing", "Networking and Internet Architecture", "Other Computer Science", "Operating Systems", "Performance", "Programming Languages", "Robotics", "Symbolic Computation", "Sound", "Software Engineering", "Social and Information Networks", "Systems and Control", "MAYBE differential geometry", "Econometrics", "General Economics", "Theoretical Economics", "Audio and Speech Processing", "Image and Video Processing", "Signal Processing", "Systems and Control", "MAYBE functional analysis", "General Relativity and Quantum Cosmology", "High Energy Physics - Experiment", "High Energy Physics - Lattice", "High Energy Physics - Phenomenology", "High Energy Physics - Theory", "Commutative Algebra", "Algebraic Geometry", "Analysis of PDEs", "Algebraic Topology", "Classical Analysis and ODEs", "Combinatorics", "Category Theory", "Complex Variables", "Differential Geometry", "Dynamical Systems", "Functional Analysis", "General Mathematics", "General Topology", "Group Theory", "Geometric Topology", "History and Overview", "ALIAS Information Theory", "K-Theory and Homology", "Logic", "Metric Geometry", "ALIAS Mathematical Physics", "Numerical Analysis", "Number Theory", "Operator Algebras", "Optimization and Control", "Mathematical Physics", "Probability", "Quantum Algebra", "Rings and Algebras", "Representation Theory", "Symplectic Geometry", "Spectral Theory", "Statistics Theory", "MAYBE materials theory", "Adaptation and Self-Organizing Systems", "Chaotic Dynamics", "Cellular Automata and Lattice Gases", "Pattern Formation and Solitons", "Exactly Solvable and Integrable Systems", "Nuclear Experiment", "Nuclear Theory", "MAYBE Pattern Formation and Solitons", "Accelerator Physics", "Atmospheric and Oceanic Physics", "Applied Physics", "Atomic and Molecular Clusters", "Atomic Physics", "Biological Physics", "Chemical Physics", "Classical Physics", "Computational Physics", "Data Analysis, Statistics and Probability", "Physics Education", "Fluid Dynamics", "General Physics", "Geophysics", "History and Philosophy of Physics", "Instrumentation and Detectors", "Medical Physics", "Optics", "Plasma Physics", "Popular Physics", "Physics and Society", "Space Physics", "MAYBE Plasma Physics", "MAYBE Quantum Algebra", "Quantitative Biology", "Biomolecules", "Cell Behavior", "Genomics", "Molecular Networks", "Neurons and Cognition", "Other Quantitative Biology", "Populations and Evolution", "Quantitative Methods", "Subcellular Processes", "Tissues and Organs", "Computational Finance", "Economics", "General Finance", "Mathematical Finance", "Portfolio Management", "Pricing of Securities", "Risk Management", "Statistical Finance", "Trading and Market Microstructure", "Quantum Physics", "MAYBE Solvable Integrable Systems", "Applications", "Computation", "Methodology", "Machine Learning", "Other Statistics", "ALIAS Statistics Theory", "MAYBE Superconductivity"}];


ArXivCategoriesTop[cut_Integer:172]/;cut<=172:=ArXivCategoriesTop[cut]=
				Take[ReverseSort@Counts[Values[arXivCategoriesPrimaryAssoc[All]]],cut]


ArXivCategoriesTop[All]:=ArXivCategoriesTop[All]=ArXivCategoriesTop[];


(*the following cases should be addressed through ArXivDatasetAggregate||prefix=="astro-ph"||prefix=="cond-mat"||prefix=="q-bio"*)


ArXivDataset[cat_String]/;(MemberQ[arXivCategoriesUnion,cat](*&&cat!="astro-ph"&&cat!="cond-mat"&&cat!="q-bio"*)):=
			ArXivDataset[cat]=Lookup[arXivDatasetItem,Lookup[GroupBy[Normal@arXivCategoriesPrimaryAssoc[All],Last->First],cat]]


ArXivDataset[{cat_String,All}]/;(MemberQ[arXivCategoriesUnion,cat](*&&cat!="astro-ph"&&cat!="cond-mat"&&cat!="q-bio"*)):=
			ArXivDataset[{cat,All}]=Lookup[arXivDatasetItem,Cases[Normal@arXivCategoriesAssoc[All],HoldPattern[id_String->lc_List?(MemberQ[#,cat]&)]:>id]]


ArXivDatasetLookup[key_String,cat_String]/;(MemberQ[datasetKeys,key](*&&MemberQ[arXivCategoriesUnion,cat]*)):=
			ArXivDatasetLookup[key,cat]=Cases[ArXivDataset[cat],(key->term_):>term,{2}]


ArXivDatasetLookup[key_String,{cat_String,All}]/;(MemberQ[datasetKeys,key](*&&MemberQ[arXivCategoriesUnion,cat]*)):=
			ArXivDatasetLookup[key,{cat,All}]=Cases[ArXivDataset[{cat,All}],(key->term_):>term,{2}]


arXivIDsAssoc[cat_]:=arXivIDsAssoc[cat]=ArXivDatasetLookup["id",cat];


ArXivIDs[cat_]:=arXivIDsAssoc[cat]


arXivCategoriesAssoc[cat_]:=arXivCategoriesAssoc[cat]=
				AssociationThread[ArXivDatasetLookup["id",cat],StringSplit[#," "]&/@ArXivDatasetLookup["categories",cat]]
ArXivCategories[id_String,cat_]:=Lookup[arXivCategoriesAssoc[cat],id]


ArXivCategoriesID[cat_]:=arXivCategoriesAssoc[cat]


arXivCategoriesPrimaryAssoc[cat_]:=arXivCategoriesPrimaryAssoc[cat]=Map[First,arXivCategoriesAssoc[cat]];
ArXivCategoriesPrimary[id_String,cat_]:=Lookup[arXivCategoriesPrimaryAssoc[cat],id]


(* ::Subsubsection::Closed:: *)
(*Dataset aggregate*)


ArXivDatasetAggregate[prefix_String]:=ArXivDatasetAggregate[prefix]=Block[{databraw},
								databraw=ArXivDataset[#]&/@Flatten@StringCases[arXivCategoriesUnion,prefix~~___];
								DeleteCases[DeleteDuplicates[Flatten[databraw,1]],_ArXivDataset(*to understand*)]]




ArXivDatasetAggregate[{prefix_String,All}]:=ArXivDatasetAggregate[{prefix,All}]=Block[{databraw},
								databraw=ArXivDataset[{#,All}]&/@Flatten@StringCases[arXivCategoriesUnion,prefix~~___];
								DeleteCases[DeleteDuplicates[Flatten[databraw,1]],_ArXivDataset]]

(*ArXivDataset[prefix_String]/;(!MemberQ[arXivCategoriesUnion,prefix](*the following to fix:*)
						||prefix=="astro-ph"||prefix=="cond-mat"||prefix=="q-bio"):=ArXivDatasetAggregate[prefix]*)


(* ::Subsection:: *)
(*Dataset elements*)


(* ::Subsubsection::Closed:: *)
(*Titles*)


(*Clear[ArXivTitles]*)
arXivTitlesAssoc[cat_]:=arXivTitlesAssoc[cat]=
				AssociationThread[ArXivDatasetLookup["id",cat],ArXivDatasetLookup["title",cat]]


arXivTitlesAssoc[All]:=arXivTitlesAssoc[All]=
				AssociationThread[ArXivDatasetLookup["id"],ArXivDatasetLookup["title"]];


ArXivTitlesID[cat_]:=arXivTitlesAssoc[cat]


ArXivTitles[id_String,cat_:All]:=Lookup[arXivTitlesAssoc[cat],id]


(* ::Subsubsection::Closed:: *)
(*Abstracts*)


(*Clear[ArXivAbstracts]*)
arXivAbstractsAssoc[cat_]:=arXivAbstractsAssoc[cat]=
				AssociationThread[ArXivDatasetLookup["id",cat],ArXivDatasetLookup["abstract",cat]]


arXivAbstractsAssoc[All]:=arXivAbstractsAssoc[All]=
				AssociationThread[ArXivDatasetLookup["id"],ArXivDatasetLookup["abstract"]];


ArXivAbstracts[id_,cat_:All]:=Lookup[arXivAbstractsAssoc[cat],id]


ArXivAbstractsID[cat_]:=arXivAbstractsAssoc[cat]


(* ::Subsubsection::Closed:: *)
(*Versions and date structuring*)


dateDays=dateStrings;


dateMonths=Map[Take[#,2]&,dateStrings];


dateYears=Map[Take[#,1]&,dateStrings];


arXivIDsDated[All,int_:"Month"]:=arXivIDsDated[All,int]=
	Which[  
			int==="Day",AssociationThread[ArXivIDs[All],dateDays],
			int==="Month",AssociationThread[ArXivIDs[All],dateMonths],
			int==="Year",AssociationThread[ArXivIDs[All],dateYears]]
arXivIDsDated[cat_,int_:"Month"]:=arXivIDsDated[cat,int]=AssociationThread[ArXivIDs[cat],Lookup[arXivIDsDated[All,int],ArXivIDs[cat]]]


ArXivDatesID[cat_,int_:"Month"]:=arXivIDsDated[cat,int]


arXivVersionsAssoc[cat_]:=arXivVersionsAssoc[cat]=
				AssociationThread[ArXivDatasetLookup["id",cat],ArXivDatasetLookup["versions",cat]]


arXivVersionsAssoc[All]:=arXivVersionsAssoc[All]=
				AssociationThread[ArXivDatasetLookup["id"],ArXivDatasetLookup["versions"]];


ArXivVersions[id_,cat_:All]:=Lookup[arXivVersionsAssoc[cat],id]


ArXivVersionsID[cat_]:=arXivVersionsAssoc[cat]


(*can be redundant with dateObjects*)


(*Clear[ArXivVersionFirstDate]*)
arXivVersionsFirstDate[cat___]:=
	arXivVersionsFirstDate[cat]=
		Block[{assMonths},
				assMonths=<|"Jan"->1,"Feb"->2,"Mar"->3,"Apr"->4,"May"->5,"Jun"->6,"Jul"->7,"Aug"->8,"Sep"->9,"Oct"->10,"Nov"->11,"Dec"->12|>;
				AssociationThread[ArXivDatasetLookup["id",cat],
				Map[DateObject[#,"Day"]&,
				Map[{ToExpression@#[[3]],assMonths[#[[2]]],ToExpression@#[[1]]}&,
				Map[StringSplit[StringDrop[StringDrop[#,-13],5]]&,
				Last/@Last/@First/@ArXivDatasetLookup["versions",cat]]]]]]


ArXivVersionsFirstDate[id_,cat___]:=Lookup[arXivVersionsFirstDate[cat],id]


ArXivVersionsFirstID[cat_]:=arXivVersionsFirstDate[cat]
ArXivVersionsFirstID[All]:=ArXivVersionsFirstID[All]=arXivVersionsFirstDate[];


arXivDatasetDated[cat_][int_]/;cat=!=All:=
	(*arXivDatasetDated[cat][int]=*)
	Block[{catF,invcasF,categNameF},
	catF[arg_]:=Which[Head[cat]===String,
					First/@StringSplit/@ArXivDatasetLookup["categories",arg],
					Head[cat]===List,
					StringSplit/@ArXivDatasetLookup["categories",arg]];
	categNameF[argcat_String]:=
			Which[MemberQ[arXivCategoriesUnion,argcat]&&argcat!="cond-mat"&&argcat!="astro-ph",
						argcat,
						!(MemberQ[arXivCategoriesUnion,argcat]&&argcat!="cond-mat"&&argcat!="astro-ph"),
						Alternatives@@Flatten@StringCases[arXivCategoriesUnion,argcat~~__]];
	invcasF[arg_]:=Transpose@{ArXivDatasetLookup["id",arg],catF[arg]};
	Map[Lookup[
			arXivDatasetItem,
			First/@
			Which[
			Head[cat]===String,Cases[invcasF[#],{_,categNameF[cat]}],
			Head[cat]===List,Cases[invcasF[#],{_,_List?(MemberQ[#,categNameF@cat[[1]]]&)}]]]&,
					arXivDatasetDated[All][int]]]


(*mostly redundant*)


(*ArXivVersionsFirstID is the only that deserves to survives*)


(*gives arrors*)


(*really useful?*)
(*arXivDates[cat___]["Day"]:=AssociationThread[arXivIDsAssoc[cat],Values[arXivVersionFirstDate[cat]]]
arXivDates[cat___]["Month"]:=Map[DateObject[Drop[Part[#,1],-1],"Month"]&,AssociationThread[arXivIDsAssoc[cat],Values[arXivVersionsFirstDate[cat]]]]
arXivDates[cat___]["Year"]:=Map[DateObject[Drop[Part[#,1],-2],"Year"]&,AssociationThread[arXivIDsAssoc[cat],Values[arXivVersionsFirstDate[cat]]]]*)


(* ::Subsubsection::Closed:: *)
(*Author functionality*)


(*Clear[ArXivAuthors]*)
arXivAuthorsAssoc[cat_]:=arXivAuthorsAssoc[cat]=
							AssociationThread[ArXivDatasetLookup["id",cat],
								DeleteCases[Map[
									StringReplace[#,{(StartOfString ~~Whitespace) | (Whitespace ~~ EndOfString) :> "",
											("The BABAR Collaboration: B. Aubert, et al"|"The BABAR Collaboration, B. Aubert, et al")->"BABAR Collaboration"}]&,
	                                     
											Map[Sequence@@@
													StringSplit[#,{" and ",","}]&,StringReplace[#,", and "->" , "]&/@
															StringDelete[#,{"("~~__~~")","\n"}]&/@ArXivDatasetLookup["authors",cat]]
													],"",{2}]]
													
arXivAuthorsAssoc[All]:=arXivAuthorsAssoc[All]=
							AssociationThread[ArXivDatasetLookup["id"],
								DeleteCases[Map[
									StringReplace[#,{(StartOfString ~~Whitespace) | (Whitespace ~~ EndOfString) :> "",
											("The BABAR Collaboration: B. Aubert, et al"|"The BABAR Collaboration, B. Aubert, et al")->"BABAR Collaboration"}]&,
	                                     
											Map[Sequence@@@
													StringSplit[#,{" and ",","}]&,StringReplace[#,", and "->" , "]&/@
															StringDelete[#,{"("~~__~~")","\n"}]&/@ArXivDatasetLookup["authors"]]
													],"",{2}]];
													
ArXivAuthorsID[cat_]:=arXivAuthorsAssoc[cat]


ArXivAuthors[id_,cat_:All]:=Lookup[arXivAuthorsAssoc[cat],id]


(*Clear[arXivAuthorsTop]*)
ArXivAuthorsTop[cut_Integer,cat_]:=ArXivAuthorsTop[cut,cat]=
										Cases[Normal@ReverseSort@Counts@Flatten[Values@arXivAuthorsAssoc[cat]],
												HoldPattern[_String->_Integer?(#>cut&)]]


ArXivArticlesAuthor[author_String]/;MemberQ[Flatten@Values@Take[arXivAuthorsAssoc[All]],author]:=ArXivArticlesAuthor[author]=
										<|author->
										Cases[List@@@Normal@arXivAuthorsAssoc[All],
												{id_String,{author}}|{id_String,{author,__}}|{id_String,{__,author}}|{id_String,{__,author,__}}
												:>id
												]|>

ArXivArticlesAuthor[author_String,cat_:All]/;(MemberQ[Flatten@Values@Take[arXivAuthorsAssoc[cat]],author]):=
							ArXivArticlesAuthor[author,cat]=
										<|author->
										Cases[List@@@Normal@arXivAuthorsAssoc[cat],
												{id_String,{author}}|{id_String,{author,__}}|{id_String,{__,author}}|{id_String,{__,author,__}}
												:>id
												]|>
												
ArXivArticlesAuthor[authors_List,cat___]:=Merge[Map[ArXivArticlesAuthor[#,cat]&,authors],First]

ArXivArticlesAuthor[author_String,catL_List]:=Merge[Map[ArXivArticlesAuthor[author,#]&,catL],Flatten]

ArXivArticlesAuthor[authors_List,catL_List]:=Merge[MapThread[ArXivArticlesAuthor[#1,#2]&,{authors,catL}],Flatten]


(* ::Section:: *)
(*4. Word statistics*)


(* ::Subsection::Closed:: *)
(*Total articles trends*)


ArXivArticlesTrend[cat_,int_:"Month"]:=
					ArXivArticlesTrend[cat,int]=
					Block[{groupBy},
					groupBy=GroupBy[List@@@Normal@arXivIDsDated[cat,int],Last->First];
					Map[Length,groupBy]]


(* ::Subsection:: *)
(*Cleaning words new*)


(* ::Subsubsection::Closed:: *)
(*Cleaned - ID*)


(*we should not delete punctuation, especially for distinguishing sentences*)


arXivTitlesTextWordsID[cat_]:=arXivTitlesTextWordsID[cat]=
		ParallelMap[ToLowerCase@TextWords@#&,ArXivTitlesID[cat]]


Options[ArXivTitlesCleanID]={"Stopwords"->True,"Dollar"->True};


ArXivTitlesCleanID[cat_,OptionsPattern[ArXivTitlesCleanID]]:=
	ArXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
	Which[
			OptionValue["Dollar"]&&OptionValue["Stopwords"],
			arXivTitlesTextWordsID[cat],
			OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteStopwords@#&,arXivTitlesTextWordsID[cat]],
			!OptionValue["Dollar"]&&OptionValue["Stopwords"],
			ParallelMap[DeleteCases[#,"$"]&,arXivTitlesTextWordsID[cat]],
			!OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteCases[DeleteStopwords@#,"$"]&,arXivTitlesTextWordsID[cat]]]


arXivAbstractsTextWordsID[cat_]:=arXivAbstractsTextWordsID[cat]=
		ParallelMap[ToLowerCase@TextWords@#&,ArXivAbstractsID[cat]]


Options[ArXivAbstractsCleanID]={"Stopwords"->True,"Dollar"->True};
ArXivAbstractsCleanID[cat_,OptionsPattern[ArXivAbstractsCleanID]]:=
	ArXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
	Which[
			OptionValue["Dollar"]&&OptionValue["Stopwords"],
			arXivAbstractsTextWordsID[cat],
			OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteStopwords@#&,arXivAbstractsTextWordsID[cat]],
			!OptionValue["Dollar"]&&OptionValue["Stopwords"],
			ParallelMap[DeleteCases[#,"$"]&,arXivAbstractsTextWordsID[cat]],
			!OptionValue["Dollar"]&&!OptionValue["Stopwords"],
			ParallelMap[DeleteCases[DeleteStopwords@#,"$"]&,arXivAbstractsTextWordsID[cat]]]


(* ::Subsubsection::Closed:: *)
(*Cleaned - date*)


(*arXivIDsDated[cat_,int_:"Month"]:=arXivIDsDated[cat,int]=ParallelMap[ArXivDatasetLookup["id",#]&,arXivDatasetDated[cat][int]]*)


(*arXivDateObjectsID=AssociationThread[ArXivDatasetLookup["id"],dateObjects];*)


Options[ArXivTitlesCleanDated]={"Stopwords"->False,"Dollar"->False};
ArXivTitlesCleanDated[cat_,int___:"Month",OptionsPattern[ArXivTitlesCleanDated]]:=
			ArXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
						Block[{groupBy},
							groupBy=GroupBy[List@@@Normal@arXivIDsDated[cat,int],Last->First];	
							AssociationThread[Keys[groupBy],	
								Map[Lookup[
									ArXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
											#]&,Values@groupBy]]]


Options[ArXivAbstractsCleanDated]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsCleanDated[cat_,int___:"Month",OptionsPattern[ArXivAbstractsCleanDated]]:=
			ArXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
						Block[{groupBy},
							groupBy=GroupBy[List@@@Normal@arXivIDsDated[cat,int],Last->First];	
							AssociationThread[Keys[groupBy],	
								Map[Lookup[
									ArXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
											#]&,Values@groupBy]]]


(*to compare with arXivTitlesCleanDated*)


(* ::Subsection::Closed:: *)
(*Single word counting*)


(*rigorous because cut off infinite*)


Options[ArXivTitlesWordsTop]={"Stopwords"->False,"Dollar"->False};
ArXivTitlesWordsTop[cat_,cut_Integer,OptionsPattern[ArXivTitlesWordsTop]]:=
	ArXivTitlesWordsTop[cat,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten@Values@ArXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],UpTo@cut]


Options[ArXivAbstractsWordsTop]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsWordsTop[cat_,cut_Integer,OptionsPattern[ArXivAbstractsWordsTop]]:=
	ArXivAbstractsWordsTop[cat,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten@Values@ArXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],UpTo@cut]


Options[ArXivTitlesWordID]={"Stopwords"->False,"Dollar"->False};
ArXivTitlesWordID[cat_,word_String,OptionsPattern[ArXivTitlesWordID]]:=
	ArXivTitlesWordID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Association@Cases[
			Normal@ArXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
						HoldPattern[_String->_List?(MemberQ[#,word]&)]]
Options[ArXivAbstractsWordID]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsWordID[cat_,word_String,OptionsPattern[ArXivAbstractsWordID]]:=
	ArXivAbstractsWordID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Association@Cases[
			Normal@ArXivAbstractsWordID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
						HoldPattern[_String->_List?(MemberQ[#,word]&)]]


Options[ArXivTitlesWordDated]={"Stopwords"->False,"Dollar"->False};
ArXivTitlesWordDated[cat_,word_String,OptionsPattern[ArXivTitlesWordDated]]:=
	ArXivTitlesWordDated[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Cases[#,_List?(MemberQ[#,word]&)]&,
			ArXivTitlesCleanDated[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]
Options[ArXivAbstractsWordDated]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsWordDated[cat_,word_String,OptionsPattern[ArXivAbstractsWordDated]]:=
	ArXivAbstractsWordDated[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Cases[#,_List?(MemberQ[#,word]&)]&,
			ArXivAbstractsCleanDated[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]


Options[ArXivTitlesWordTrend]={"Stopwords"->False,"Dollar"->False};

ArXivTitlesWordTrend[cat_,cut_:\[Infinity],int_:"Month",OptionsPattern[ArXivTitlesWordTrend]]:=
	ArXivTitlesWordTrend[cat,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,
				ArXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				]
ArXivTitlesWordTrend[cat_,word_String,int_:"Month",OptionsPattern[ArXivTitlesWordTrend]]:=
	ArXivTitlesWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		(*<|word->*)Map[Lookup[#,word]&,
				ArXivTitlesWordTrend[cat,\[Infinity],int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				](*|>*)
ArXivTitlesWordTrend[cat_,word_Or,int_:"Month",OptionsPattern[ArXivTitlesWordTrend]]:=
	ArXivTitlesWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Merge[Map[ArXivTitlesWordTrend[cat,#,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,List@@word],Total]


Options[ArXivAbstractsWordTrend]={"Stopwords"->False,"Dollar"->False};

ArXivAbstractsWordTrend[cat_,cut_:\[Infinity],int_:"Month",OptionsPattern[ArXivAbstractsWordTrend]]:=
	ArXivAbstractsWordTrend[cat,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,
				ArXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				]
ArXivAbstractsWordTrend[cat_,word_String,int_:"Month",OptionsPattern[ArXivAbstractsWordTrend]]:=
	ArXivAbstractsWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		(*<|word->*)Map[Lookup[#,word]&,
				ArXivAbstractsWordTrend[cat,\[Infinity],int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]
				](*|>*)
ArXivAbstractsWordTrend[cat_,word_Or,int_:"Month",OptionsPattern[ArXivAbstractsWordTrend]]:=
	ArXivAbstractsWordTrend[cat,word,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Merge[Map[ArXivAbstractsWordTrend[cat,#,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,List@@word],Total]


(* ::Subsection:: *)
(*Neighbour words*)


(* ::Subsubsection::Closed:: *)
(*Titles*)


Options[ArXivTitlesWordNeighboursID]={"Stopwords"->False,"Dollar"->False};

ArXivTitlesWordNeighboursID[cat_,n_Integer:2,OptionsPattern[ArXivTitlesWordNeighboursID]]:=
	ArXivTitlesWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=Map[Partition[#,n,1]&,ArXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]];
			resultAsString=Map[StringRiffle,resultAsList,{2}]]
			
ArXivTitlesWordNeighboursID[cat_,word_String,OptionsPattern[ArXivTitlesWordNeighboursID]]:=
	ArXivTitlesWordNeighboursID[cat,word,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{length},
			length=Length@StringSplit[word];
			Association@Cases[Normal@ArXivTitlesWordNeighboursID[cat,length],HoldPattern[_String->_List?(MemberQ[#,word]&)]]]


Options[ArXivTitlesWordNeighboursTop]={"Stopwords"->False,"Dollar"->False};
ArXivTitlesWordNeighboursTop[cat_,n_Integer:2,cut_Integer:10000,OptionsPattern[ArXivTitlesWordNeighboursTop]]:=
	ArXivTitlesWordNeighboursTop[cat,n,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten[
					Values[ArXivTitlesWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]],
										1],UpTo[cut]]


Options[ArXivTitlesWordNeighboursDated]={"Stopwords"->False,"Dollar"->False};
ArXivTitlesWordNeighboursDated[cat_,n_Integer:2,int_:"Month",OptionsPattern[ArXivTitlesWordNeighboursDated]]:=
	ArXivTitlesWordNeighboursDated[cat,n,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=Map[Partition[#,n,1]&,ArXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],{2}];
			resultAsString=Map[StringRiffle,resultAsList,{3}]]
		


ArXivTitlesWordNeighboursTrend[cat_,n_Integer:2,cut_Integer:10000,int_:"Month"]:=
	ArXivTitlesWordNeighboursTrend[cat,n,int]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,
				ArXivTitlesWordNeighboursDated[cat,n,int,"Stopwords"->False,"Dollar"->False]
				]
				
ArXivTitlesWordNeighboursTrend[cat_,wordNeigh_String,int_:"Month"]:=
	ArXivTitlesWordNeighboursTrend[cat,wordNeigh,int]=
		Block[{lengthNeigh},
				lengthNeigh=Length@StringSplit[wordNeigh];
				(*<|string->*)
					Map[Lookup[#,wordNeigh]&,ArXivTitlesWordNeighboursTrend[cat,lengthNeigh,int]](*|>*)
				]
				
ArXivTitlesWordNeighboursTrend[cat_,wordNeigh_Or,int_:"Month"]:=
	ArXivTitlesWordNeighboursTrend[cat,wordNeigh,int]=
		Merge[Map[ArXivTitlesWordNeighboursTrend[cat,#,int]&,List@@wordNeigh],Total]


(* ::Subsubsection::Closed:: *)
(*Abstracts*)


Options[ArXivAbstractsWordNeighboursID]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsWordNeighboursID[cat_,n_Integer:2,OptionsPattern[ArXivAbstractsWordNeighboursID]]:=
	ArXivAbstractsWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=ParallelMap[Partition[#,n,1]&,ArXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]];
			resultAsString=ParallelMap[StringRiffle,resultAsList,{2}]]


Options[ArXivAbstractsWordNeighboursTop]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsWordNeighboursTop[cat_,n_Integer:2,cut_Integer:10000,OptionsPattern[ArXivAbstractsWordNeighboursTop]]:=
	ArXivAbstractsWordNeighboursTop[cat,n,cut,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Take[ReverseSort@Counts@Flatten[Values[ArXivAbstractsWordNeighboursID[cat,n,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]],1],UpTo[cut]]


Options[ArXivAbstractsWordNeighboursDated]={"Stopwords"->False,"Dollar"->False};
ArXivAbstractsWordNeighboursDated[cat_,n_Integer:2,int_:"Month",OptionsPattern[ArXivAbstractsWordNeighboursDated]]:=
	ArXivAbstractsWordNeighboursDated[cat,n,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{resultAsList,resultAsString},
			resultAsList=Map[Partition[#,n,1]&,ArXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],{2}];
			resultAsString=Map[StringRiffle,resultAsList,{3}]]


Options[ArXivAbstractsWordNeighboursTrend]={"Stopwords"->False,"Dollar"->False};

ArXivAbstractsWordNeighboursTrend[cat_,n_Integer:2,cut_Integer:10000,int_:"Month",OptionsPattern[ArXivAbstractsWordNeighboursTrend]]:=
	ArXivAbstractsWordNeighboursTrend[cat,n,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Map[Take[ReverseSort@Counts@Flatten[#,1],UpTo[cut]]&,ArXivAbstractsWordNeighboursDated[cat,n,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]

ArXivAbstractsWordNeighboursTrend[cat_,string_String,cut_Integer:10000,int_:"Month",OptionsPattern[ArXivAbstractsWordNeighboursTrend]]:=
	ArXivAbstractsWordNeighboursTrend[cat,string,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{lengthNeigh},
				lengthNeigh=Length@StringSplit[string];
				(*<|string->*)
					Map[Lookup[#,string]&,ArXivAbstractsWordNeighboursTrend[cat,lengthNeigh,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]](*|>*)
				]
				
ArXivAbstractsWordNeighboursTrend[cat_,wordNeigh_Or,cut_:10000,int_:"Month",OptionsPattern[ArXivAbstractsWordNeighboursTrend]]:=
	ArXivAbstractsWordNeighboursTrend[cat,wordNeigh,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Merge[Map[ArXivAbstractsWordNeighboursTrend[cat,#,cut,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]&,List@@wordNeigh],Total]


(* ::Subsection::Closed:: *)
(*Combination words *)


Options[ArXivTitlesWordCombinationID]={"Stopwords"->False,"Dollar"->False};
Options[ArXivTitlesWordCombinationID]={"Stopwords"->False,"Dollar"->False};
Options[ArXivTitlesWordCombinationDated]={"Stopwords"->False,"Dollar"->False};
Options[ArXivTitlesWordCombinationTrend]={"Stopwords"->False,"Dollar"->False};

Options[ArXivAbstractsWordCombinationID]={"Stopwords"->False,"Dollar"->False};
Options[ArXivAbstractsWordCombinationID]={"Stopwords"->False,"Dollar"->False};
Options[ArXivAbstractsWordCombinationDated]={"Stopwords"->False,"Dollar"->False};
Options[ArXivAbstractsWordCombinationTrend]={"Stopwords"->False,"Dollar"->False};


ArXivTitlesWordCombinationID[cat_,wordComb_And,OptionsPattern[ArXivTitlesWordCombinationID]]:=
	ArXivTitlesWordCombinationID[cat,wordComb,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=ArXivTitlesCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[MemberQ[arg,#]&,List@@wordComb];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


ArXivAbstractsWordCombinationID[cat_,wordComb_And,OptionsPattern[ArXivAbstractsWordCombinationID]]:=
	ArXivAbstractsWordCombinationID[cat,wordComb,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=ArXivAbstractsCleanID[cat,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[MemberQ[arg,#]&,List@@wordComb];
		mq[arg_]:=And@@Map[MemberQ[arg,#]&,List@@wordComb];
		Association@Cases[Normal@cleanA,HoldPattern[_String->_List?(mq[#]&)]]]


ArXivTitlesWordCombinationDated[cat_,wordComb_And,int_:"Month",OptionsPattern[ArXivTitlesWordCombinationDated]]:=
	ArXivTitlesWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=ArXivTitlesCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[MemberQ[arg,#]&,List@@wordComb];
		AssociationThread[Keys@cleanA,
		Map[Cases[#,_?(mq[#]&)]&,Values@cleanA]]]


ArXivTitlesWordCombinationTrend[cat_,wordComb_And,int_:"Month",OptionsPattern[ArXivTitlesWordCombinationTrend]]:=
	ArXivTitlesWordCombinationTrend[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		 Map[Length,ArXivTitlesWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]


ArXivAbstractsWordCombinationDated[cat_,wordComb_And,int_:"Month",OptionsPattern[ArXivAbstractsWordCombinationDated]]:=
	ArXivAbstractsWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{cleanA,mq},
		cleanA=ArXivAbstractsCleanDated[cat,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]];
		mq[arg_]:=And@@Map[MemberQ[arg,#]&,List@@wordComb];
		AssociationThread[Keys@cleanA,
		Map[Cases[#,_?(mq[#]&)]&,Values@cleanA]]]


ArXivAbstractsWordCombinationTrend[cat_,wordComb_And,int_:"Month",OptionsPattern[ArXivAbstractsWordCombinationTrend]]:=
	ArXivAbstractsWordCombinationTrend[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		 Map[Length,ArXivAbstractsWordCombinationDated[cat,wordComb,int,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]


(*below to do*)


(*just fix a word or pair of words and look how frequently other words pair with them*)


(*ArXivAbstractsCombinationCount[cat_,cut_Integer,int_:"Month"]:=ArXivAbstractsCombinationCount[cat,cut,int]=
					Block[{keyCombs},
					keyCombs=Tuples[Keys@ArXivAbstractsWordsTop[cat,cut,int],{2}];
					Map[ArXivAbstractsCombinationCount[cat,#,int]&,keyCombs]]*)


(*ArXivAbstractsCombinationsTop[cat_,cut_Integer,int_:"Month"]:=ArXivAbstractsCombinationsTop[cat,cut,int]=
					ReverseSort@Merge[Values@ArXivAbstractsCombinationCount[cat,cut,int],Total]*)


(* ::Subsection::Closed:: *)
(*ArXiv Plot*)


ArXivPlot[All,cat_,int___:"Month",options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[KeyMap[DateObject,ArXivArticlesTrend[cat,int]],options]


arXivPlotWordKernel[word_String,cat_,part_(*,int_:"Month",cut_Integer:1000*)]:=
	Block[{wordRank,wordTrend(*,int="Month"*)},
			wordRank=Length@StringSplit[word];
			wordTrend=Which[part==="Titles",
							If[wordRank==1,(*First@Values@*)ArXivTitlesWordTrend[cat,word(*,int*)],(*First@Values@*)ArXivTitlesWordNeighboursTrend[cat,word,"Month"]],
							part==="Abstracts",
							If[wordRank==1,(*First@Values@*)ArXivAbstractsWordTrend[cat,word(*,int*)],(*First@Values@*)ArXivAbstractsWordNeighboursTrend[cat,word,10000,"Month"]]];
			KeyMap[DateObject,DeleteMissing@
							Merge[{wordTrend,ArXivArticlesTrend[cat,"Month"]},N@Divide[#[[1]],#[[2]]]&]
							]]
							
arXivPlotWordKernel[All,word_String,cat_,part_(*,int_:"Month",cut_Integer:1000*)]:=
	Block[{wordRank,wordTrend(*,int="Month"*)},
			wordRank=Length@StringSplit[word];
			wordTrend=Which[part==="Titles",
							If[wordRank==1,(*First@Values@*)ArXivTitlesWordTrend[cat,word(*,int*)],(*First@Values@*)ArXivTitlesWordNeighboursTrend[cat,word,"Month"]],
							part==="Abstracts",
							If[wordRank==1,(*First@Values@*)ArXivAbstractsWordTrend[cat,word(*,int*)],(*First@Values@*)ArXivAbstractsWordNeighboursTrend[cat,word,10000,"Month"]]];
			KeyMap[DateObject,DeleteMissing@
							wordTrend
							]]
							
arXivPlotWordKernel[wordComb_And,cat_,part_]:=
			Block[{combTrend},
			combTrend=Which[part==="Titles",
							ArXivTitlesWordCombinationTrend[cat,wordComb],
							part==="Abstracts",
							ArXivAbstractsWordCombinationTrend[cat,wordComb]];
			KeyMap[DateObject,DeleteMissing@
							Merge[{combTrend,ArXivArticlesTrend[cat]},N@Divide[#[[1]],#[[2]]]&]
							]]
							
arXivPlotWordKernel[All,wordComb_And,cat_,part_]:=
			Block[{combTrend},
			combTrend=Which[part==="Titles",
							ArXivTitlesWordCombinationTrend[cat,wordComb],
							part==="Abstracts",
							ArXivAbstractsWordCombinationTrend[cat,wordComb]];
			KeyMap[DateObject,DeleteMissing@
							combTrend
							]]

ArXivPlot[word_String,cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[#,cat,part(*,int,cut*)]&,{word}],options]
														
ArXivPlot[wordL_List,cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,part(*,int,cut*)]&,wordL],options]
	
ArXivPlot[wordComb_And,cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[wordComb,cat,part],options]

ArXivPlot[wordCombL:{_And..},cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[#,cat,part]&,wordCombL],options]


ArXivPlot[All,word_String,cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[First@Map[arXivPlotWordKernel[All,#,cat,part(*,int,cut*)]&,{word}],options]
														
ArXivPlot[All,wordL_List,cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,part(*,int,cut*)]&,wordL],options]
	
ArXivPlot[All,wordComb_And,cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[arXivPlotWordKernel[All,wordComb,cat,part],options]

ArXivPlot[All,wordCombL:{_And..},cat_,part_,(*int_:"Month",cut_Integer:1000,*)options___:OptionsPattern[DateListPlot]]:=
	DateListPlot[Map[arXivPlotWordKernel[All,#,cat,part]&,wordCombL],options]



(* ::Subsection::Closed:: *)
(*Word search (can be extended)*)


(* ::Input:: *)
(**)


ArXivTitlesWordSearch[word_String,cat_,cut_:2000]:=Cases[Transpose@{Range[cut],Normal@ArXivTitlesWordsTop[cat,cut]},{_,HoldPattern[word->_]}]
ArXivAbstractsWordSearch[word_String,cat_,cut_:2000]:=Cases[Transpose@{Range[cut],Normal@ArXivAbstractsWordsTop[cat,cut]},{_,HoldPattern[word->_]}]


ArXivTitlesWordNeighboursSearch[wordNeigh_String,cat_,cut_:2000]:=Cases[Transpose@{Range[cut],Normal@ArXivTitlesWordNeighboursTop[cat,Length@StringSplit@wordNeigh,cut]},{_,HoldPattern[wordNeigh->_]}]
ArXivAbstractsWordNeighboursSearch[wordNeigh_String,cat_,cut_:2000]:=Cases[Transpose@{Range[cut],Normal@ArXivAbstractsWordNeighboursTop[cat,Length@StringSplit@wordNeigh,cut]},{_,HoldPattern[wordNeigh->_]}]


(* ::Input:: *)
(*(*ArXivTitleWordSearch[word_String,{cat_,All},cut_:2000]:=Cases[Transpose@{Range[cut],Normal@ArXivTitleWordsTop[{cat,All},cut]},{_,HoldPattern[word->_]}]*)*)


(* ::Subsection::Closed:: *)
(*Word citations (can be extended)*)


ArXivTitlesWordCitationID[cat_,word_String]:=
	ArXivTitlesWordCitationID[cat,word]=
		Block[{ids,part},
		ids=Keys@ArXivTitlesWordID[cat,word];
		part=Partition[ids,UpTo[500]];
		Association[Rule@@@Partition[Flatten[Map[ArXivCitationsTotal,part]],2]]]


ArXivTitlesWordNeighboursCitationID[cat_,word_String]:=
	ArXivTitlesWordNeighboursCitationID[cat,word]=
		Block[{ids,part},
		ids=Keys@ArXivTitlesWordNeighboursID[cat,word];
		part=Partition[ids,UpTo[500]];
		Association[Rule@@@Partition[Flatten[Map[ArXivCitationsTotal,part]],2]]]


(*ArXivTitlesWordCitationTrend[cat_,word_String,int_:"Month"]:=
		(*ArXivTitlesWordCitationTrend[cat,word,int]=*)
			Block[{list,mainsplit,res=500,numpart,listpart,mainalg,ass},
					list=Normal@ArXivTitlesCleanDated[cat,int];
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


(* ::Subsection:: *)
(*WordCloud code to update*)


(* ::Subsubsection::Closed:: *)
(*Title words redundant code*)


(*using a map on dated dataset is not effective for parallelism*)


arXivTitlesDated[cat_,int_:"Month"]:=arXivTitlesDated[cat,int]=Map[ArXivDatasetLookup["title",#]&,arXivDatasetDated[cat][int]]


arXivTitlesClean0[cat_,int_]:=arXivTitlesClean0[cat,int]=Map[DeleteStopwords@ToLowerCase@#&,(*EchoTiming@*)ParallelMap[TextWords[#]&,
																					arXivTitlesDated[cat,int]],{2}]
arXivTitlesCleanComplete[cat_,int_]:=arXivTitlesCleanComplete[cat,int]=Map[ToLowerCase@#&,(*EchoTiming@*)ParallelMap[TextWords[#]&,
																					arXivTitlesDated[cat,int]],{2}]



(*to save memory apply DeleteStopwords only later!*)


Options[arXivTitlesClean]={"Complete"->False};
arXivTitlesClean[cat_,int_:"Month",OptionsPattern[arXivTitlesClean]]:=
If[OptionValue["Complete"],arXivTitlesCleanComplete[cat,int],arXivTitlesClean0[cat,int]]


arXivTitlesWordCount[cat_,int_:"Month"]:=arXivTitlesWordCount[cat,int]=
		Apply[TimeSeries,
		{List@@@Normal[Map[ReverseSort@Counts@Flatten[#]&,arXivTitlesClean[cat,int]]]}]


arXivTitlesWordCount[cat_,word_String,int_:"Month"]:=arXivTitlesWordCount[cat,word,int]=
		TimeSeries@@List@MapAt[Lookup[#,word]&,Normal@arXivTitlesWordCount[cat,int],{All,2}]


arXivTitlesCleanDated[cat_,int_:"Month"]:=arXivTitlesCleanDated[cat,int]=
				Association[Rule@@@Transpose@List[
				Transpose@{ArXivVersionFirstDate[#,cat]&/@ArXivDatasetLookup["id",cat],ArXivDatasetLookup["id",cat]},
					Flatten[Values@Normal[arXivTitlesClean[cat,int]],1]]]


(*ArXivTitlesCombinationCount[cat_,wordl_List,int_:"Month"]:=ArXivTitlesCombinationCount[cat,wordl,int]=
					
					TimeSeries@@{List@@@Block[{mq},
							mq[arg_]:=And@@Map[MemberQ[arg,#]&,wordl];
							MapAt[
							Length,MapAt[Cases[#,_List?(mq[#]&)]&,
											ArXivTitlesClean[cat,int]//Normal,
									{All,2}],
									{All,2}]
							]}
							(*time series*)*)
(*ArXivAbstractsCombinationCount[cat_,wordl_List,int_:"Month"]:=ArXivAbstractsCombinationCount[cat,wordl,int]=
					
					TimeSeries@@{List@@@Block[{mq},
							mq[arg_]:=And@@Map[MemberQ[arg,#]&,wordl];
							MapAt[
							Length,MapAt[Cases[#,_List?(mq[#]&)]&,
											ArXivAbstractsClean[cat,int]//Normal,
									{All,2}],
									{All,2}]
							]}*)


(* ::Subsubsection::Closed:: *)
(*WordCloud titles video (to update)*)


(*PlotLabel->labels[[First[#2]]],
													ScalingFunctions->"Log",PlotTheme->"NeonColor",Background->GrayLevel[.2],ImageSize->{600,600}*)


(*ClearAll[arXivTitlesWordCloud]
arXivTitlesWordCloud[cat_,int_:"Month",options:OptionsPattern[WordCloud]]:=arXivTitlesWordCloud[cat,int,options]=
			Block[{dates,labels,clouds},
								
								dates=Which[(*int=="Day",
											Map[StringRiffle[ToString/@DateValue[First[#],{"Year","Month","Day"}],"-"]&,
												Normal[ArXivTitlesWordCount[cat,int]]],*)
												(*date range is better*)
											int=="Month",
											Map[StringRiffle[ToString/@#,"-"]&,
												Keys[ArXivTitlesCleanDated[cat,int]]],
											int=="Year",
											Map[ToString@First[#]&,
												Keys[ArXivTitlesCleanDated[cat,int]]]];
							    labels=Take[Map[Style["arXiv ["<>cat<>"]"<>"\n"<>"article title words"<>"\n"<>#<>"\n",22,LightBlue]&,dates],-3];
								clouds=Parallelize@MapIndexed[WordCloud[
													Take[List@@@Normal@ReverseSort@Counts@Flatten[#],UpTo@50]&,
													Disk[],
													options]&,										
													Take[Values@ArXivTitlesCleanDated[cat],-3]];	
								AssociationThread[dates,clouds]
													]*)


(*arXivTitlesWordCloud[cat_,int_:"Month"]:=arXivTitlesWordCloud[cat,int]=
			Block[{dates,labels,clouds},
								
								dates=Which[(*int=="Day",
											Map[StringRiffle[ToString/@DateValue[First[#],{"Year","Month","Day"}],"-"]&,
												Normal[ArXivTitlesWordCount[cat,int]]],*)
												(*date range is better*)
											int=="Month",
											Map[StringRiffle[ToString/@DateValue[First[#],{"Year","Month"}],"-"]&,
												Normal[ArXivTitlesWordTrend[cat,int]]],
											int=="Year",
											Map[ToString@DateValue[First[#],{"Year"}]&,
												Normal[ArXivTitlesWordTrend[cat,int]]]];
							    labels=Map[Style["arXiv ["<>cat<>"]"<>"\n"<>"article title words"<>"\n"<>#<>"\n",22,LightBlue]&,dates];
								clouds=Parallelize@MapIndexed[WordCloud[
													#,
													Disk[],
													PlotLabel->labels[[First[#2]]],
													ScalingFunctions->"Log",PlotTheme->"NeonColor",Background->GrayLevel[.2],ImageSize->{600,600}]&,										
													Last/@Normal[ArXivTitlesWordTrend[cat,int]]];	
								AssociationThread[dates,clouds]
													]*)


(*ArXivTitlesWordCloudVideo[cat_,int_:"Month"]:=ArXivTitlesWordCloudVideo[cat,int]=
				SlideShowVideo[Values[arXivTitlesWordCloud[cat,int]],DefaultDuration->300]*)


(* ::Section:: *)
(*5. Neural networks*)


(* ::Subsection:: *)
(*Embeddings*)


(* ::Subsubsection::Closed:: *)
(*Vocabularies titles & abstracts*)


Options[ArXivTitlesVocabulary]={"Stopwords"->False,"Dollar"->False};


ArXivTitlesVocabulary[catL_List,OptionsPattern[ArXivTitlesVocabulary]]:=ArXivTitlesVocabulary[catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
								Union@Flatten@Map[Union@Flatten@Values[ArXivTitlesCleanDated[#,"Month","Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]&,catL]
ArXivTitlesVocabulary[cut_Integer,OptionsPattern[ArXivTitlesVocabulary]]:=
						ArXivTitlesVocabulary[Keys@ArXivCategoriesTop[cut],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


Options[ArXivAbstractsVocabulary]={"Stopwords"->False,"Dollar"->False};


ArXivAbstractsVocabulary[catL_List,OptionsPattern[ArXivAbstractsVocabulary]]:=ArXivAbstractsVocabulary[catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Union@Flatten@Map[Union@Flatten@Values[ArXivAbstractsCleanDated[#,"Month","Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]]&,catL];
ArXivAbstractsVocabulary[cut_Integer,OptionsPattern[ArXivAbstractsVocabulary]]:=
		ArXivAbstractsVocabulary[Keys@ArXivCategoriesTop[cut],"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


(* ::Subsubsection::Closed:: *)
(*Embedding Layer*)


embeddingVoc[depth_, vocabulary_] :=
	 NetGraph @
		FunctionLayer[
			Module[{emb1, emb2, posembed},
				emb1 = EmbeddingLayer[depth][#Input];
				posembed = SequenceIndicesLayer[50][#Input];
				emb2 = EmbeddingLayer[depth][posembed];
				emb1 + emb2
			]&
			,
			"Input" -> {"Varying", NetEncoder[{"Class", vocabulary}]}
		]


(* ::Subsection:: *)
(*NNs*)


(* ::Subsubsection::Closed:: *)
(*Elementary Recurrent Layer*)


netRecurrentElem[dim_Integer,drop_:0.9]:=NetGraph[
												{"Drop1"->DropoutLayer[drop],
												"LSTM1"->LongShortTermMemoryLayer[dim,"Input"->{"Varying",dim}],
												"SL1"->SequenceLastLayer[]},

												{NetPort["In1"]->"Drop1","Drop1"->"LSTM1","LSTM1"->"SL1","SL1"->NetPort["Out"]},

												"In1"->{"Varying",dim},"Out"->Automatic
												]


(* ::Subsubsection::Closed:: *)
(*Category classifier net*)


Options[ArXivClassifyCategoryNet]={"Stopwords"->True,"Dollar"->True};


ArXivClassifyCategoryNet[catL_List,dim_List,drop_:0.9,OptionsPattern[ArXivClassifyCategoryNet]]/;Length[dim]===3:=
	ArXivClassifyCategoryNet[catL,dim,drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
			Block[{classes=catL, 
					vocT=ArXivTitlesVocabulary[catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
					vocA=ArXivAbstractsVocabulary[catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]},
					NetGraph[
							{"preTitles"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],vocT]],
							"preAbstracts"->NetPrepend[netRecurrentElem[dim[[2]],drop],embeddingVoc[dim[[2]],vocA]],
							"Cat"->CatenateLayer[],
							"Ramp1"->Ramp,"Lin1"->LinearLayer[dim[[3]]],
							"Ramp2"->Ramp,"Lin2"->LinearLayer[Length[classes]],
							"Soft"->SoftmaxLayer[]},
							
							{NetPort["InTitles"]->"preTitles",NetPort["InAbstracts"]->"preAbstracts",
							"preTitles"->"Cat","preAbstracts"->"Cat",
							"Cat"->"Ramp1","Ramp1"->"Lin1",
							"Lin1"->"Ramp2","Ramp2"->"Lin2",
							"Lin2"->"Soft","Soft"->NetPort["Out"]},
							
							"InTitles"->NetEncoder[{"Class",vocT}],"InAbstracts"->NetEncoder[{"Class",vocA}],
							"Out"->NetDecoder[{"Class",classes}]
							]
					] 
					
ArXivClassifyCategoryNet[catL_List,dim_Integer,drop_:0.9,OptionsPattern[ArXivClassifyCategoryNet]]:=
		ArXivClassifyCategoryNet[catL,{dim,dim,dim},drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]

ArXivClassifyCategoryNet[cut_Integer,dim_List,drop_:0.9,OptionsPattern[ArXivClassifyCategoryNet]]:=
	ArXivClassifyCategoryNet[Keys@ArXivCategoriesTop[cut],dim,drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]

ArXivClassifyCategoryNet[cut_Integer,dim_Integer,drop_:0.9,OptionsPattern[ArXivClassifyCategoryNet]]:=
	ArXivClassifyCategoryNet[Keys@ArXivCategoriesTop[cut],dim,drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


(* ::Subsubsection::Closed:: *)
(*Authors classifier net*)


Options[ArXivClassifyAuthorNet]={"Stopwords"->True,"Dollar"->True};


ArXivClassifyAuthorNet[authorL_List,catL_List,dim_List,drop_:0.9,OptionsPattern[ArXivClassifyAuthorNet]]/;Length@dim===3:=
	ArXivClassifyAuthorNet[authorL,catL,dim,drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]=
		Block[{classes=authorL, 
				vocT=ArXivTitlesVocabulary[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],
				vocA=ArXivAbstractsVocabulary[Union@catL,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]},
				NetGraph[
						{"preTitles"->NetPrepend[netRecurrentElem[dim[[1]],drop],embeddingVoc[dim[[1]],vocT]],
						"preAbstracts"->NetPrepend[netRecurrentElem[dim[[2]],drop],embeddingVoc[dim[[2]],vocA]],
						"Cat"->CatenateLayer[],
						"Ramp1"->Ramp,"Lin1"->LinearLayer[dim[[3]]],
						"Ramp2"->Ramp,"Lin2"->LinearLayer[Length[classes]],
						"Soft"->SoftmaxLayer[]},
					
						{NetPort["InTitles"]->"preTitles",NetPort["InAbstracts"]->"preAbstracts",
						"preTitles"->"Cat","preAbstracts"->"Cat",
						"Cat"->"Ramp1","Ramp1"->"Lin1",
						"Lin1"->"Ramp2","Ramp2"->"Lin2",
						"Lin2"->"Soft","Soft"->NetPort["Out"]},
					
						"InTitles"->NetEncoder[{"Class",vocT}],"InAbstracts"->NetEncoder[{"Class",vocA}],
						"Out"->NetDecoder[{"Class",classes}]
						]
				]
				
ArXivClassifyAuthorNet[authorL_List,catL_List,dim_Integer,drop_:0.9,OptionsPattern[ArXivClassifyAuthorNet]]/;Length@dim===3:=
	ArXivClassifyAuthorNet[authorL,catL,{dim,dim,dim},drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]

ArXivClassifyAuthorNet[authorL_List,cat_,dim_List,drop_:0.9,OptionsPattern[ArXivClassifyAuthorNet]]/;Length@dim===3:=
	ArXivClassifyAuthorNet[authorL,{cat},dim,drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]

ArXivClassifyAuthorNet[authorL_List,cat_,dim_Integer,drop_:0.9,OptionsPattern[ArXivClassifyAuthorNet]]:=
	ArXivClassifyAuthorNet[authorL,{cat},{dim,dim,dim},drop,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


(* ::Subsection:: *)
(*Training and testing sets*)


(* ::Subsubsection::Closed:: *)
(*Train & test category*)


Options[ArXivClassifyCategoryTrainTest]={"Stopwords"->True,"Dollar"->True};


ArXivClassifyCategoryTrainTest[catL_List,nids_Integer,OptionsPattern[ArXivClassifyCategoryTrainTest]]:=Block[{listIDs,listFull,classes,td},
							classes=catL;
							listIDs[argcat_]:=RandomSample[ArXivIDs[argcat],UpTo@nids];
							listFull=MapThread[
							Association["InTitles"->#1,"InAbstracts"->#2,"Out"->#3]&,
												{Flatten[Map[Lookup[ArXivTitlesCleanID[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],listIDs[#]]&,classes],1],
												Flatten[Map[Lookup[ArXivAbstractsCleanID[#,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],listIDs[#]]&,classes],1],
												Flatten[Map[Table[#,Length[listIDs[#]]]&,classes],1]
																		}];
							td=TakeDrop[RandomSample@listFull,
							Floor[9/10 Length[listFull]]];
							Map[Merge[#,Identity]&,td]]
							
ArXivClassifyCategoryTrainTest[cut_Integer,nids_Integer,OptionsPattern[ArXivClassifyCategoryTrainTest]]:=
			ArXivClassifyCategoryTrainTest[Keys@ArXivCategoriesTop[cut],nids,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


(* ::Subsubsection::Closed:: *)
(*Train & test authors*)


Options[ArXivClassifyAuthorTrainTest]={"Stopwords"->True,"Dollar"->True};


ArXivClassifyAuthorTrainTest[authorL_List,catL_List,nids_Integer,OptionsPattern[ArXivClassifyAuthorTrainTest]]:=
						Block[{listIDs,listCats,listFull,classes,td},
								classes=authorL;
								listIDs[argaut_,argcat_]:=RandomSample[First@Values@ArXivArticlesAuthor[argaut,argcat],UpTo@nids];
								listFull=MapThread[
													Association["InTitles"->#1,"InAbstracts"->#2,"Out"->#3]&,
															{Flatten[MapThread[
															Lookup[ArXivTitlesCleanID[#2,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],listIDs[#1,#2]]&,
																	{classes,catL}],1],
															Flatten[MapThread[
															Lookup[ArXivAbstractsCleanID[#2,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]],listIDs[#1,#2]]&,
																	{classes,catL}],1],
															Flatten[MapThread[
															Table[#1,Length[listIDs[#1,#2]]]&,
																	{classes,catL}],1]}
													];
								td=TakeDrop[RandomSample@listFull,
								Floor[9/10 Length[listFull]]];
								Map[Merge[#,Identity]&,td]]


ArXivClassifyAuthorTrainTest[authorL_List,cat_,nids_Integer,OptionsPattern[ArXivClassifyAuthorTrainTest]]:=
							ArXivClassifyAuthorTrainTest[authorL,Table[cat,Length@authorL],nids,"Stopwords"->OptionValue["Stopwords"],"Dollar"->OptionValue["Dollar"]]


(* ::Subsection::Closed:: *)
(*Further NNs (next release)*)


(* ::Subsubsection:: *)
(*Introductions/formulas/citations embeddings*)


(* ::Subsubsection:: *)
(*Predict date*)


(* ::Subsubsection:: *)
(*Transformer NN classifier*)


(* ::Section:: *)
(*6. LLM functionality*)


(* ::Subsection::Closed:: *)
(*Explain concept*)


Options[ArXivExplainConcept]={"LLMUse"->True};


ArXivExplainConcept[concept_String,id_String,OptionsPattern[ArXivExplainConcept]]:=
	Block[{text},
		text=ArXivTeXIntroduction[id];
		If[OptionValue["LLMUse"],
		LLMFunction["Given this text: `1`, explain what is the concept: "<>concept][text],
		FindTextualAnswer[text,"What is "<>concept<>"?",3,{"Probability","HighlightedSentence"}]]]


ArXivExplainConcept[concept_String,idL_List,OptionsPattern[ArXivExplainConcept]]:=
	Block[{texts},
		texts=DeleteCases[Map[ArXivTeXIntroduction[#]&,idL],_?(!MatchQ[#,_String]&)];
		If[OptionValue["LLMUse"],
		LLMFunction["Given this list of texts: `1`, explain what is the concept: "<>concept][texts],
		Map[FindTextualAnswer[#,"What is "<>concept<>"?",3,{"Probability","HighlightedSentence"}]&,texts]]]


Options[ArXivExplainAuthor]={"LLMUse"->True};


(*add another parameter or option limiting the number of articles and choosing them by citations*)


(* ::Subsection::Closed:: *)
(*Explain Author*)


ArXivExplainAuthor[authorL_List,catL_List]:=
Block[{mapauth,name,articles,intros,summaries},
name=First@TakeLargestBy[authorL,StringLength,1];
mapauth=MapThread[Values[ArXivArticlesAuthor[#1,#2]]&,{authorL,catL}];
articles=(*EchoFunction[Length]@*)Flatten@mapauth;
intros=(*EchoFunction[Length]@*)DeleteCases[MapIndexed[((*Print[First@#2];*)ArXivTeXIntroduction[#])&,articles],_?(!MatchQ[#,_String]&)];
summaries=Map[TextSummarize,intros];
LLMFunction["Given the article summaries `1`, create a report of the work of their author, "<>name][summaries]]


ArXivExplainAuthor[authorL_List,cat___]:=
Block[{mapauth,name,articles,intros,summaries},
name=First@TakeLargestBy[authorL,StringLength,1];
mapauth=Map[Values[ArXivArticlesAuthor[#1,cat]]&,authorL];
articles=(*EchoFunction[Length]@*)Flatten@mapauth;
intros=(*EchoFunction[Length]@*)DeleteCases[MapIndexed[((*Print[First@#2];*)ArXivTeXIntroduction[#])&,articles],_?(!MatchQ[#,_String]&)];
summaries=Map[TextSummarize,intros];
LLMFunction["Given the article summaries `1`, create a report of the work of their author, "<>name][summaries]]

ArXivExplainAuthor[author_String]:=ArXivExplainAuthor[{author}]
ArXivExplainAuthor[author_String,cat_]:=ArXivExplainAuthor[{author},{cat}]


(* ::Section:: *)
(*-1. Package Footer*)


End[];
EndPackage[];

(* ::Package:: *)

(* ::Section:: *)
(*0. Package Header*)


(* ::Subsection:: *)
(*Begin Package*)


BeginPackage["DanieleGregori`ArXivExplore`"];


(* ::Subsection:: *)
(*Version*)


versionPaclet="1.2.0";


dateDataset="2026-11";


developmentVersionQ=False;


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


ArXivDatasetSubset::usage =
"ArXivDatasetSubset[idL_List] allow to create a custom dataset with the given article id list 'idL'.";


arXivDatasetKeys::usage = "arXivDatasetKeys returns all possible database keys";


(* ::Subsection::Closed:: *)
(*Categories*)


ArXivCategories::usage = 
"ArXivCategories[id] returns all the categories of a given id, searching in the whole ArXiv dataset;
ArXivCategories[id,cat] returns all the categories of a given id, from the ArXiv subdataset of the given category;
ArXivCategories[All,cat] returns all categories of a given category 'cat', associated with their id.";


ArXivCategoriesPrimary::usage = 
"ArXivCategoriesPrimary[id] returns all primary categories of a given id, searching in the whole ArXiv dataset;
ArXivCategoriesPrimary[id,cat] returns all primary categories of a given id, from the ArXiv subdataset of the given category;
ArXivCategoriesPrimary[All,cat] returns all primary categories of a given category 'cat', associated with their id.";


ArXivTopCategories::usage = 
"ArXivTopCategories[All] returns the ranking of all primary categories, in terms of their corresponding total articles;
ArXivTopCategories[cut] returns only the first 'cut' most frequent primary categories, with the number of corresponding articles.";


ArXivCategoriesLegend::usage = "ArXivCategoriesLegend[cat_String] associates each primary category name with its fulldescription.";


arXivCategoriesUnion::usage = "arXivCategoriesUnion returns all possible categories";


(*arXivCategoriesAssoc;*)


(* ::Subsection::Closed:: *)
(*T EX scraping*)


ArXivTeXDocument::usage = "ArXivTeXDocument[id] scrapes the TeX document of a given article id.";


ArXivTeXSections::usage = "ArXivTeXSections[id] scrapes from the TeX source the sections of a given article id.";


ArXivTeXIntroduction::usage = "ArXivTeXIntroduction[id] scrapes from the TeX source the introduction section of a given article id.";


arXivTeXIntroductionExtract;


arXivTeXIntroductionList;


arXivTeXIntroductionListClean;


ArXivTeXPreamble::usage =
"ArXivTeXPreamble[id] scrapes TeX preamble of a given article id.";


(*arXivTeX must still improve*)
arXivTeX::usage =
"arXivTeX[id] scrapes TeX source of a given article id.";


(*arXivTeXBeginEnd;*)


(*arXivTeXPartVisualize;*)


ArXivTeXFormulae::usage = 
"ArXivTeXFormulae[tex] scrapes from source TeX 'tex' all formulae and returns an association with each type;
ArXivTeXFormulae[tex,key] scrapes from source TeX 'tex' the formulae only of a given type 'key'.";


(* ::Subsection::Closed:: *)
(*Citations*)


ArXivCitationsTotal::usage = 
"ArXivCitationsTotal[id_String] returns the total citations of a given article id;
ArXivCitationsTotal[idL_List] returns the total citations of a each article of the id list 'idL'.";


ArXivCitations::usage = 
"ArXivCitations[id_String] returns all ids of articles citing a given article id;
ArXivCitations[idL_List] returns all ids of articles citing each article of the id list 'idL'.";


ArXivCitationsAuthor::usage = 
"ArXivCitationsAuthor[author_Entity] returns all pairs of ids of which the first is an article of a given author entity - on all ArXiv - and the last is another paper that cites it;
ArXivCitationsAuthor[author_String] returns all pairs of ids of which the first is an article of a given author - on all ArXiv - and the last is another paper that cites it;
ArXivCitationsAuthor[author_String,cat] returns all pairs of ids of which the first is an article of a given author - in category 'cat' - and the last is another paper that cites it;
ArXivCitationsAuthor[authorL_List,cat] returns all pairs of ids of which the first is an article of a given list of authors 'authorL' - in category 'cat' - and the last is another paper that cites it;
ArXivCitationsAuthor[authorL_List,catL_List] returns all pairs of ids of which the first is an article of a given the two lists 'doubleL' - the first made of author names and the second of corresponding categories - and the last is another paper that cites it.";


ArXivAuthorGraph::usage = 
"ArXivAuthorGraph[author_Entity] returns a citation graph of a given author registered entity;
ArXivAuthorGraph[author_String,cat_] returns a citation graph of a given author in a given category 'cat';
ArXivAuthorGraph[authorL_List,cat_] returns a citation graph of a given author list 'authorL' in a given category 'cat';
ArXivAuthorGraph[authorL_List,catL_List] returns a citation graph of a given the two lists 'doubleL' - the first made of author names and the second of corresponding categories.";


ArXivCitationsGraph::usage = 
"ArXivCitationsGraph[id_String] returns the citation graph of the given article id;
ArXivCitationsGraph[idL_List] returns the citation graph of the given article list 'idL';
ArXivCitationsGraph[id_String,n_Integer] returns the n-times iterated citation graph of the given article id;
ArXivCitationsGraph[idL_List,n_Integer] returns the n-times iteratied citation graph of the given article list 'idL'.";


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
"ArXivTitles[id] returns all the titles of a given article id;
ArXivTitles[All,cat] returns all titles of a given category 'cat', associated with their id.";


(* ::Subsubsection::Closed:: *)
(*Abstracts*)


ArXivAbstracts::usage = 
"ArXivAbstracts[id] returns all the abstracts of a given article id;
ArXivAbstracts[All,cat] returns all abstracts of a given category 'cat', associated with their id.";


(* ::Subsubsection::Closed:: *)
(*Versions*)


ArXivVersions::usage = 
"ArXivVersions[id] returns all the versions of a given article id, searching in the whole ArXiv dataset;
ArXivVersions[All] returns all versions on all ArXiv, associated with their id;
ArXivVersions[id,cat] returns all the versions of a given article id, from the ArXiv subdataset of the given category;
ArXivVersions[All,cat] returns all versions of a given category 'cat', associated with their id.";


(*arXivVersionsID::usage=
"arXivVersionsID[All] returns all versions on all ArXiv, associated with their id;
arXivVersionsID[cat] returns all versions of a given category 'cat', associated with their id.";*)


arXivVersionsFirstID::usage = 
"arXivVersionsFirstID[All] returns all first versions dates on all ArXiv, associated with their id;
arXivVersionsFirstID[cat] returns all first versions dates of a given category 'cat', associated with their id.";


ArXivDates::usage =
"ArXivDates[All] returns all first versions dates on all ArXiv, associated with their id;
ArXivDates[cat] returns all first versions dates on all ArXiv, associated with their id;
ArXivDates[All,cat,int] returns an association between all article ids of a given category 'cat' and their dates in time resolution 'int'.";


(*ArXivVersions::usage = "ArXivVersions[category] returns all article versions of a given primary category.";*)


(*ArXivVersionFirstDate::usage = "ArXivVersionFirstDate[idmcategory] returns the first article versions of a given id in a given primary category.";*)


(* ::Subsubsection::Closed:: *)
(*Authors*)


(*double author list to fix*)


ArXivAuthors::usage = 
"ArXivAuthors[id] returns the authors (appropriately cleaned) of a given article id, searching on all ArXiv;
ArXivAuthors[id,cat] returns the authors (appropriately cleaned) of a given article id, searching only in the category 'cat';
ArXivAuthors[All,cat] returns all authors (appropriately cleaned) of a given category.";


ArXivTopAuthors::usage = 
"ArXivTopAuthors[All,n] returns all most prolific authors on all ArXiv, with more than 'n' papers;
ArXivTopAuthors[cat,n] returns all most prolific authors in a given category 'cat', with more than 'n' papers.";


ArXivAuthorArticles::usage = 
"ArXivAuthorArticles[author_Entity] returns all articles of a given author, as registered entity;
ArXivAuthorArticles[author_String] returns all articles of a given author, searching on all ArXiv;
ArXivAuthorArticles[author_String,cat] returns all articles of a given author, searching only in a given category 'cat';
ArXivAuthorArticles[authorL_List,cat] returns all articles of a given author, with possible names given as a list 'authorL', searching only in a given category 'cat';
ArXivAuthorArticles[author_String,cat] returns all articles of a given author searching in all categories of the list 'catL';
ArXivAuthorArticles[authorL_List,catL_List] returns all articles of a given author, with possible names given as a list 'authorL', searching in each category of the list 'catL'.";


ArXivAuthorRegister::usage =
"ArXivAuthorRegister[author,authorS_String,cat] registers a single entity with label 'author' for author 'authorS' in category 'cat';
ArXivAuthorRegister[author,authorL_List,cat] registers a single entity with label 'author' from list 'authorL' of author names in category 'cat';
ArXivAuthorRegister[author,authorL_List,catL_List] registers a single entity with label 'author' from list 'authorL' of author names in categories 'catL'.";


(* ::Subsection:: *)
(*Word statistics*)


(* ::Subsubsection::Closed:: *)
(*Cleaned titles/abstracts*)


arXivTitlesCleanID::usage =
"arXivTitlesCleanID[cat] returns an association between all cleaned titles in a given category 'cat' associated and their respective ids.";
arXivTitlesCleanDated::usage =
"arXivTitlesCleanDated[cat,int] returns an association between all cleaned titles in a given category 'cat' associated and their respective dates.";


arXivAbstractsCleanID::usage =
"arXivAbstractsCleanID[cat] returns an association between all cleaned abstracts in a given category 'cat' associated and their respective ids.";
arXivAbstractsCleanDated::usage =
"arXivAbstractsCleanDated[cat,int] returns an association between all cleaned abstracts in a given category 'cat' associated and their respective dates.";


(* ::Subsubsection::Closed:: *)
(*Single words*)


arXivTitlesWordID::usage =
"arXivTitlesWordID[cat_,word_String] returns all cleaned titles in which a 'word' appears, associated with their article ids";
arXivAbstractsWordID::usage =
"arXivAbstractsWordID[cat_,word_String] returns all cleaned abstracts in which a 'word' appears, associated with their article ids";


arXivTitlesWordDated::usage =
"arXivTitlesWordDated[cat_,word_String] returns all cleaned titles in which a 'word' appears, associated with their dates";
arXivAbstractsWordDated::usage =
"arXivAbstractsWordDated[cat_,word_String] returns all cleaned abstracts in which a 'word' appears, associated with their dates";


arXivTitlesWordTrend::usage=
"arXivTitlesWordTrend[cat,word_String,int_:\"Month\"] returns all total title words 'word', associated with their dates of time resolutions 'int'.";
arXivAbstractsWordTrend::usage=
"arXivAbstractsWordTrend[cat,word_String,int_:\"Month\"] returns all total abstract words 'word', associated with their dates of time resolutions 'int'.";


(* ::Subsubsection::Closed:: *)
(*Neighbour words*)


arXivTitlesWordNeighboursID::usage =
"arXivTitlesWordNeighboursID[cat,n_Integer:2] returns all 'n'-neighbour words in cleaned titles of a given category 'cat', as an association with their ids;
arXivTitlesWordNeighboursID[cat,wordNeigh_String] returns all cleaned titles where the word neighbour combination 'wordNeigh' appears, in a given category 'cat', as an association with their ids.";
arXivTitlesWordNeighboursDated::usage=
"arXivTitlesWordNeighboursDated[cat,n_Integer,int_:\"Month\"] returns all 'n'-neighbour words in cleaned titles of a given category 'cat', as an association with its date strings of resolution 'int'.";
arXivTitlesWordNeighboursTop::usage=
"arXivTitlesWordNeighboursTop[cat,n_Integer:2,cut_Integer] returns all most frequent ever 'n'-neighbour words in cleaned titles of a given category 'cat', up to a cut-off 'cut'.";


arXivAbstractsWordNeighboursID::usage =
"arXivAbstractsWordNeighboursID[cat,n_Integer:2] returns all 'n'-neighbour words in cleaned abstracts of a given category 'cat', as an association with their ids.";
arXivAbstractsWordNeighboursDated::usage=
"arXivAbstractsWordNeighboursDated[cat,n_Integer,int_:\"Month\"] returns all 'n'-neighbour words in cleaned abstracts of a given category 'cat', as an association with its dates of resolution 'int'.";
arXivAbstractsWordNeighboursTop::usage=
"arXivAbstractsWordNeighboursTop[cat,n_Integer:2,cut_Integer:100] returns all most frequent ever 'n'-neighbour words in cleaned abstracts of a given category 'cat', up to a cut-off 'cut'.";


arXivTitlesWordNeighboursTrend::usage =
"arXivTitlesWordNeighboursTrend[cat,n_Integer:2,cut_Integer:10000,int_:\"Month\"] returns all most frequent 'n'-neighbour words in cleaned titles of a given category 'cat', as an association with its dates of resolution 'int', up to a cut-off 'cut';
arXivTitlesWordNeighboursTrend[cat,wordNeigh_String,cut_Integer:10000,int:\"Month\"] returns all total occurences of neighbour words 'wordNeigh' in titles of a given category 'cat', as an association with its dates of resolution 'int', using a cut-off 'cut'.";

arXivAbstractsWordNeighboursTrend::usage =
"arXivAbstractsWordNeighboursTrend[cat,n_Integer:2,cut_Integer:100,int_:\"Month\"] returns all most frequent 'n'-neighbour words in cleaned abstracts of a given category 'cat', as an association with its dates of resolution 'int', up to a cut-off 'cut';
arXivAbstractsWordNeighboursTrend[cat,wordNeigh_String,cut_Integer:100,int_:\"Month\"] all total occurences of neighbour words 'wordNeigh' in abstracts of a given category 'cat', as an association with its dates of resolution 'int', using a cut-off 'cut'.";


(* ::Subsubsection::Closed:: *)
(*Combinations words*)


arXivTitlesWordCombinationID::usage = 
"arXivTitlesWordCombinationID[cat,wordComb_And,int_:\"Month\"] returns all cleaned titles where the combination of words 'wordComb' appears, associated with their article ids.";


arXivAbstractsWordCombinationID::usage =
"arXivAbstractsWordCombinationID[cat,wordComb_And,int_:\"Month\"] returns all cleaned abstracts where the combination of words 'wordComb' appears, associated with their article ids.";


arXivTitlesWordCombinationDated::usage = 
"arXivTitlesWordCombinationDated[cat,wordComb_And,int_:\"Month\"] returns all cleaned titles where the combination of words 'wordComb' appears, associated with their dates of time resolutions 'int'.";


arXivAbstractsWordCombinationDated::usage =
"arXivAbstractsWordCombinationDated[cat,wordComb_And,int_:\"Month\"] returns all cleaned abstracts where the combination of words 'wordComb' appears, associated with their dates of time resolutions 'int'.";


arXivTitlesWordCombinationTrend::usage = 
"arXivTitlesWordCombinationTrend[cat,wordComb_And,int_:\"Month\"] returns all total combinations of title words 'wordComb', associated with their dates of time resolutions 'int'.";


arXivAbstractsWordCombinationTrend::usage = 
"arXivAbstractsWordCombinationTrend[cat,wordComb_And,int_:\"Month\"] returns all total combinations of abstract words 'wordComb', associated with their dates of time resolutions 'int'.";


(* ::Subsubsection::Closed:: *)
(*Top*)


ArXivTopTitles::usage = 
"ArXivTopTitles[cat,cutoff] returns all 'cutoff' most frequent title words, with their number of occurrences, in a given category 'cat';
ArXivTopTitles[cat,cutoff,n] returns all 'cutoff' most frequent title 'n'-words neighbours, with their number of occurrences, in a given category 'cat'.";
ArXivTopAbstracts::usage = 
"ArXivTopAbstracts[cat,cutoff] returns all 'cutoff' most frequent abstract words, with their number of occurrences, in a given category 'cat';
ArXivTopAbstracts[cat,cutoff,n] returns all 'cutoff' most frequent abstract 'n'-words neighbours, with their number of occurrences, in a given category 'cat'.";


(*combinations to add*)


(* ::Subsubsection::Closed:: *)
(*Word citations*)


ArXivCitationsTitles::usage=
"ArXivCitationsTitles[logos,cat] returns all total citations of all articles containing a certain word or word combination 'logos' in their titles, in category 'cat', associated with their ids.";


ArXivCitationsAbstracts::usage=
"ArXivCitationsAbstracts[logos,cat] returns all total citations of all articles containing a certain word or word combination 'logos' in their abstracts, in category 'cat', associated with their ids.";


(* ::Subsection::Closed:: *)
(*ArXivLogos*)


ArXivLogosTitles::usage = 
"ArXivLogosTitles[word_String,cat] returns all titles in category 'cat' containing the word 'word', associated with their article id or date;
ArXivLogosTitles[wordAnd_And,cat] returns all titles in category 'cat' containing the word conjuction (And) 'wordAnd', associated with their article id or date;
ArXivLogosTitles[wordOr_Or,cat] returns all titles in category 'cat' containing the word inclusive disjunction (Or) 'wordOr', associated with their article id or date;
ArXivLogosTitles[wordXor_Xor,cat] returns all titles in category 'cat' containing the word exclusive disjunction (Xor) 'wordXor', associated with their article id or date;
ArXivLogosTitles[wordAndOr,cat] returns all titles in category 'cat' containing the conjuction (And) of word inclusive disjunctions (Or) 'wordAndOr', associated with their article id or date.";


ArXivLogosAbstracts::usage = 
"ArXivLogosAbstracts[word_String,cat] returns all abstracts in category 'cat' containing the word 'word', associated with their article id or date;
ArXivLogosAbstracts[wordAnd_And,cat] returns all abstracts in category 'cat' containing the word conjuction (And) 'wordAnd', associated with their article id or date;
ArXivLogosAbstracts[wordOr_Or,cat] returns all abstracts in category 'cat' containing the word inclusive disjunction (Or) 'wordOr', associated with their article id or date;
ArXivLogosAbstracts[wordXor_Xor,cat] returns all abstracts in category 'cat' containing the word exclusive disjunction (Xor) 'wordXor', associated with their article id or date;
ArXivLogosAbstracts[wordAndOr,cat] returns all abstracts in category 'cat' containing the conjuction (And) of word inclusive disjunctions (Or) 'wordAndOr', associated with their article id or date.";


(* ::Subsection::Closed:: *)
(*ArXivTrend*)


ArXivTrendArticles::usage =
"ArXivTrendArticles[cat] returns an association with the total new articles submissions in the category 'cat', for each month;
ArXivTrendArticles[cat,int] returns an association with the total new articles submissions in the category 'cat', for each time period of resolution 'int'.";


ArXivTrendTitles::usage =
"ArXivTrendTitles[word,cat] returns an association with the total articles with title word or word combination 'word' in the category 'cat', for each month;
ArXivTrendTitles[word,cat,int] returns an association with the total articles with title word or word combination 'word' in the category 'cat', for each time period of resolution 'int'.";


ArXivTrendAbstracts::usage =
"ArXivTrendAbstracts[word,cat] returns an association with the total articles with abstract word or word combination 'word' in the category 'cat', for each month;
ArXivTrendAbstracts[word,cat,int] returns an association with the total articles with abstract word or word combination 'word' in the category 'cat', for each time period of resolution 'int'.";


(* ::Subsection::Closed:: *)
(*ArXiv Plot*)


ArXivPlot::usage=
"ArXivPlot[All,cat] draws a DateListPlot of all total article submissions in category 'cat';
ArXivPlot[word_String,cat] draws a DateListPlot of the share of popularity of a title word 'word' in category 'cat';
ArXivPlot[wordL_List,cat] draws a DateListPlot of the share of popularity of the title words list 'wordL' in category 'cat';
ArXivPlot[logos,cat] draws a DateListPlot of the share of popularity of the title words logic combination 'logos' in category 'cat';
ArXivPlot[All,logos,cat] draws a DateListPlot of all total articles with the title words construct 'logos' in category 'cat'.";


ArXivPlotTitles::usage=
"ArXivPlotTitles[word_String,cat] draws a DateListPlot of the share of popularity of a title word 'word' in category 'cat';
ArXivPlotTitles[wordL_List,cat] draws a DateListPlot of the share of popularity of the title words list 'wordL' in category 'cat';
ArXivPlotTitles[logos,cat] draws a DateListPlot of the share of popularity of the title words logic combination 'logos' in category 'cat';
ArXivPlotTitles[All,logos,cat] draws a DateListPlot of all total articles with the title words construct 'logos' in category 'cat'.";


ArXivPlotAbstracts::usage=
"ArXivPlotAbstracts[word_String,cat] draws a DateListPlot of the share of popularity of an abstract word 'word' in category 'cat';
ArXivPlotAbstracts[wordL_List,cat] draws a DateListPlot of the share of popularity of the abstract words list 'wordL' in category 'cat';
ArXivPlotAbstracts[logos,cat] draws a DateListPlot of the share of popularity of the abstract words logic combination 'logos' in category 'cat';
ArXivPlotAbstracts[All,logos,cat] draws a DateListPlot of all total articles with the abstract words construct 'logos' in category 'cat'.";


(* ::Subsection:: *)
(*Neural networks*)


(* ::Subsubsection::Closed:: *)
(*Vocabularies*)


ArXivVocabularyTitles::usage = 
"ArXivVocabularyTitles[cat_String] gives the word vocabulary of all (cleaned) titles of the primary category 'cat';
ArXivVocabularyTitles[{cat_String,All}] gives the word vocabulary of all (cleaned) titles of the cross-list category 'cat';
ArXivVocabularyTitles[cut_Integer] gives the word vocabulary of all (cleaned) titles of the 'cut' most frequent categories;
ArXivVocabularyTitles[catL_List] gives the word vocabulary of all (cleaned) titles of the list of categories 'catL'.";


ArXivVocabularyAbstracts::usage = 
"ArXivVocabularyAbstracts[cat_String] gives the word vocabulary of all (cleaned) abstracts of the primary category 'cat';
ArXivVocabularyAbstracts[{cat_String,All}] gives the word vocabulary of all (cleaned) abstracts of the cross-list category 'cat';
ArXivVocabularyAbstracts[cut_Integer] gives the word vocabulary of all (cleaned) abstracts of the 'cut' most frequent categories;
ArXivVocabularyAbstracts[catL_List] gives the word vocabulary of all (cleaned) abstracts of the list of categories 'catL'.";


ArXivVocabularyIntroductions::usage =
"ArXivVocabularyIntroductions[id_String] gives the word vocabulary of TeX introduction of article 'id';
ArXivVocabularyIntroductions[idL_List] gives the word vocabulary of all TeX introductions of the articles id list 'idL'.";


(* ::Subsubsection::Closed:: *)
(*Category Classifier*)


ArXivClassifyCategoriesNet::usage = 
"ArXivClassifyCategoriesNet[cut_Integer,dim_Integer,drop] gives a net classifying the 'cut' most frequent categories, using as all linear layers' dimension 'dim', with dropout ratio 'drop';
ArXivClassifyCategoriesNet[catL_List,dim_Integer,drop] gives a net classifying the 'catL' list of categories, using as all linear layers' dimension 'dim', with dropout ratio 'drop';
ArXivClassifyCategoriesNet[catL_List,dim_List,drop] gives a net classifying the 'catL' list of categories, embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], catenate them and later pass them into a linear layer with dimension dim[[3]], with dropout ratio 'drop';
ArXivClassifyCategoriesNet[catL_List,dim_List,drop,idL_List] gives a net classifying the 'catL' list of categories, embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], introductions of article list 'idL' in dimension dim[[4]] and catenate them and later pass them into a linear layer with dimension dim[[3]], with dropout ratio 'drop'.";


ArXivClassifyCategoriesTrainTest::usage = 
"ArXivClassifyCategoriesTrainTest[idL_List] gives a training and test sets for the net ArXivClassifyCategoriesNet, using 'idL' list of articles;
ArXivClassifyCategoriesTrainTest[cut_Integer,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoriesNet[cut,dim,drop] classifying the 'cut' most frequent categories, using up to 'nids' random articles in each category;
ArXivClassifyCategoriesTrainTest[catL_List,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoriesNet[catL,dim,drop] classifying the 'catL' list of categories, using up to 'nids' random articles in each category.";


(* ::Subsubsection::Closed:: *)
(*Author Classifier*)


(*to complete with id list*)


ArXivClassifyAuthorsNet::usage = 
"ArXivClassifyAuthorsNet[authorL_:{_Entity..},dim_Integer,drop] gives a net classifying a list of author entities 'authorL', using as all linear layers' dimension 'dim', with dropout ratio 'drop';
ArXivClassifyAuthorsNet[authorL_:{_Entity..},dim_List,drop] gives a net classifying a list of author entities 'authorL', embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], (optional) introductions in dimension dim[[4]], catenate them and later passing them into a linear layer with dimension dim[[3]], with dropout ratio 'drop';
ArXivClassifyAuthorsNet[authorL_:{_Entity..},dim_List,drop,idL_List] gives a net classifying a list of author entities 'authorL', embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], introductions in dimension dim[[4]] - building introduction vocabulary with only the list of articles 'idL' - catenate them and later passing them into a linear layer with dimension dim[[3]], with dropout ratio 'drop';
ArXivClassifyAuthorsNet[authorL_List,cat,dim_Integer,drop] gives a net classifying the 'authorL' list of author strings in the same category 'cat', using as all linear layers' dimension 'dim', with dropout ratio 'drop';
ArXivClassifyAuthorsNet[authorL_List,cat,dim_List,drop] gives a net classifying the 'authorL' list of author strings in the same category 'cat', embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], catenate them and later passing them into a linear layer with dimension dim[[3]], with dropout ratio 'drop';
ArXivClassifyAuthorsNet[authorL_List,catL_List,dim_List,drop] gives a net classifying the 'authorL' list of author strings in categories given by 'catL' list, embedding titles in dimension dim[[1]], abstracts in dimension dim[[2]], catenate them and later passing them into a linear layer with dimension dim[[3]], with dropout ratio 'drop'.";


ArXivClassifyAuthorsTrainTest::usage = 
"ArXivClassifyAuthorsTrainTest[authorL_:{_Entity..},nids_Integer] gives a training and test sets for the net ArXivClassifyCategoriesNet[authorL:{_Entity..},dim,drop] classifying the 'authorL' list of author entities, using up to 'nids' random articles each;
ArXivClassifyAuthorsTrainTest[authorL_:{_Entity..},idL_List] gives a training and test sets for the net ArXivClassifyCategoriesNet[authorL:{_Entity..},dim,drop] classifying the 'authorL' list of author entities, using up the 'idL' list of articles;
ArXivClassifyAuthorsTrainTest[authorL_List,cat,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoriesNet[authorL,dim,drop] classifying the 'authorL' list of author strings in the same category 'cat', using up to 'nids' random articles each;
ArXivClassifyAuthorsTrainTest[authorL_List,catL_List,nids_Integer] gives a training and test sets for the net ArXivClassifyCategoriesNet[authorL,dim,drop] classifying the 'authorL' list of author strings, in the categories given by the list 'catL', using up to 'nids' random articles each.";


(* ::Subsubsection::Closed:: *)
(*Features*)


ArXivFeaturesCategoriesNet::usage=
"ArXivFeaturesCategoriesNet[n_Integer] returns a feature extraction net, modifying 'n' top categories classifier net;
ArXivFeaturesCategoriesNet[n_Integer,N_Integer] returns a feature extraction net, modifying 'n' top categories classifier net, trained with 'N' examples for each category;
ArXivFeaturesCategoriesNet[catL_List,N_Integer] returns a feature extraction net, modifying 'catL' categories classifier net, trained with 'N' examples for each category;
ArXivFeaturesCategoriesNet[n_Integer,N_Integer,dim_List,drop,rounds] returns a feature extraction net, modifying 'n' top categories classifier net with layers dimension list 'dim', dropout level 'drop', trained with 'N' examples for each category, in 'rounds' training rounds;
ArXivFeaturesCategoriesNet[catL_List,N_Integer,dim_List,drop,rounds] returns a feature extraction net, modifying 'catL' categories classifier net with layers dimension list 'dim', dropout level 'drop', trained with 'N' examples for each category, in 'rounds' training rounds.";


ArXivFeaturesCategoriesSet::usage=
"ArXivFeaturesCategoriesSet[idL_List] returns the 'idL' list of articles, in a form suitable for feature extraction or clustering, as an association with titles, abstracts and categories;
ArXivFeaturesCategoriesSet[n_Integer,N_Integer] returns 'N' random articles in 'n' top categories, in a form suitable for feature extraction or clustering, as an association with titles, abstracts and categories;
ArXivFeaturesCategoriesSet[catL_List,N_Integer] returns 'N' random articles in 'catL' categories list, in a form suitable for feature extraction or clustering, as an association with titles, abstracts and categories;
ArXivFeaturesCategoriesSet[catL_List,N_Integer,colorL_List] returns 'N' random articles in 'catL' categories list, in a form suitable for feature extraction or clustering, as an association with titles, abstracts, categories and colors 'colorL'.";


ArXivFeaturesCategoriesNearest::usage=
"ArXivFeaturesCategoriesNearest[set_Association,k_Integer] returns the 'k' nearest feature articles of an association of titles, abstracts and categories 'set', by using a feature extractor net trained on category classification.;
ArXivFeaturesCategoriesNearest[net_NetGraph,set_Association,k_Integer] returns the 'k' nearest feature articles of an association of titles, abstracts and categories 'set', by using a feature extractor net 'net' trained on category classification.";


ArXivFeaturesAuthorsNet::usage=
"ArXivFeaturesAuthorsNet[authorL_List] returns a feature extraction net, modifying the net classifying 'authorL' list of author entities;
ArXivFeaturesAuthorsNet[authorL_List,m,dim_List,drop,rounds] returns a feature extraction net, modifying the net classifying 'authorL' list of author entities, with layers dimension list 'dim', dropout level 'drop', trained with 'm' examples for each author, in 'rounds' training rounds.";


ArXivFeaturesAuthorsSet::usage=
"ArXivFeaturesAuthorsSet[authorL_List,idL_List,colorL_List] returns a 'idL' list of articles of author entities 'authorL', in a form suitable for feature extraction or clustering, as an association with titles, abstracts, authors and colors 'colorL';
ArXivFeaturesAuthorsSet[authorL_List,m_Integer,colorL_List] returns a 'm' number of articles for author entities 'authorL', in a form suitable for feature extraction or clustering, as an association with titles, abstracts, authors and colors 'colorL'.";


ArXivFeaturesAuthorsNearest::usage=
"ArXivFeaturesAuthorsNearest[set_Association,k_Integer] returns the 'k' nearest feature articles of an association of titles, abstracts and categories 'set', by using a feature extractor net trained for authors classification.;
ArXivFeaturesAuthorsNearest[net_NetGraph,set_Association,k_Integer] returns the 'k' nearest feature articles of an association of titles, abstracts and categories 'set', by using a feature extractor net 'net' trained for authors classification.";


(* ::Subsubsection::Closed:: *)
(*Cluster*)


(*arXivCategoriesColors;*)


(*ArXivClusterGraph;*)


ArXivClusterCategoriesGraph::usage=
"ArXivClusterCategoriesGraph[set_Association,k_Integer] clusters the articles in association 'set' by using a feature extractor net trained on category classification. The clustering is done by choosing the 'k' nearest features to each article;
ArXivClusterCategoriesGraph[net_NetGraph,set_Association,k_Integer] clusters the articles in association 'set' by using a feature extractor net 'net' trained on category classification. The clustering is done by choosing the 'k' nearest features to each article.";


ArXivClusterAuthorsGraph::usage=
"ArXivClusterAuthorsGraph[set_Association,k_Integer] clusters the articles in association 'set' by using a feature extractor net trained on authors classification. The clustering is done by choosing the 'k' nearest features to each article;
ArXivClusterAuthorsGraph[net_NetGraph,set_Association,k_Integer] clusters the articles in association 'set' by using a feature extractor net 'net' trained on authors classification. The clustering is done by choosing the 'k' nearest features to each article.";


ArXivClusterLegend::usage=
"ArXivClusterLegend[n_Integer] returns an association between the 'n' most frequent categories and colors, to be used as a legend.";


(* ::Subsection::Closed:: *)
(*LLM*)


(*use just simgle word and add criterion "MostRecent" or "MostCitations"*)


ArXivExplainConcept::usage =
"ArXivExplainConcept[concept_String,id_String] explains 'concept' given an article id;
ArXivExplainConcept[concept_String,idL_List] explains 'concept' given an articles list 'idL'.";


ArXivExplainAuthor::usage =
"ArXivExplainAuthor[author_Entity] explains the work of an 'author' as registered entity;
ArXivExplainAuthor[author_String] explains the work of an 'author' as string;
ArXivExplainAuthor[author_String,cat_] explains the work of an 'author' in category 'cat';
ArXivExplainAuthor[authorL_List] explains the work of an author whose possible names are the list 'authorL'.;
ArXivExplainAuthor[authorL_List,catL_List] the two lists 'doubleL' - the first made of author names and the second of corresponding categories.";


(* ::Subsection:: *)
(*End public Header*)


Begin["`Private`"];


(* ::Section:: *)
(*1. Files loading*)


$packageDirectory = DirectoryName[$InputFileName];


Scan[
	Get[FileNameJoin[{$packageDirectory, #}]] &,
	{
		"Dataset.wl",
		"Metadata.wl",
		"TeX.wl",
		"Citations.wl",
		"WordStatistics.wl",
		"NeuralNetworks.wl",
		"LLM.wl"
	}
];


(* ::Section:: *)
(*-1. Package Footer*)


End[];
EndPackage[];

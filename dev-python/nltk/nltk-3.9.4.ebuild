# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Natural Language Toolkit for Python"
HOMEPAGE="https://www.nltk.org/ https://github.com/nltk/nltk https://pypi.org/project/nltk/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

IUSE="
	nltk_data_tokenizers
	nltk_data_chunkers
	nltk_data_corpora
	nltk_data_grammars
	nltk_data_help
	nltk_data_misc
	nltk_data_models
	nltk_data_sentiment
	nltk_data_stemmers
	nltk_data_taggers
"

NLTK_DATA_URI="https://raw.githubusercontent.com/nltk/nltk_data/gh-pages/packages"

# Tokenizers
nltk_data_tokenizers? (
	SRC_URI+=" ${NLTK_DATA_URI}/tokenizers/punkt.zip -> nltk-punkt.zip
		${NLTK_DATA_URI}/tokenizers/punkt_tab.zip -> nltk-punkt_tab.zip"
)

# Chunkers
nltk_data_chunkers? (
	SRC_URI+=" ${NLTK_DATA_URI}/chunkers/maxent_ne_chunker.zip -> nltk-maxent_ne_chunker.zip
		${NLTK_DATA_URI}/chunkers/maxent_ne_chunker_tab.zip -> nltk-maxent_ne_chunker_tab.zip"
)

# Corpora
nltk_data_corpora? (
	SRC_URI+=" ${NLTK_DATA_URI}/corpora/abc.zip -> nltk-abc.zip
		${NLTK_DATA_URI}/corpora/alpino.zip -> nltk-alpino.zip
		${NLTK_DATA_URI}/corpora/bcp47.zip -> nltk-bcp47.zip
		${NLTK_DATA_URI}/corpora/biocreative_ppi.zip -> nltk-biocreative_ppi.zip
		${NLTK_DATA_URI}/corpora/brown.zip -> nltk-brown.zip
		${NLTK_DATA_URI}/corpora/brown_tei.zip -> nltk-brown_tei.zip
		${NLTK_DATA_URI}/corpora/cess_cat.zip -> nltk-cess_cat.zip
		${NLTK_DATA_URI}/corpora/cess_esp.zip -> nltk-cess_esp.zip
		${NLTK_DATA_URI}/corpora/chat80.zip -> nltk-chat80.zip
		${NLTK_DATA_URI}/corpora/city_database.zip -> nltk-city_database.zip
		${NLTK_DATA_URI}/corpora/cmudict.zip -> nltk-cmudict.zip
		${NLTK_DATA_URI}/corpora/comparative_sentences.zip -> nltk-comparative_sentences.zip
		${NLTK_DATA_URI}/corpora/comtrans.zip -> nltk-comtrans.zip
		${NLTK_DATA_URI}/corpora/conll2000.zip -> nltk-conll2000.zip
		${NLTK_DATA_URI}/corpora/conll2002.zip -> nltk-conll2002.zip
		${NLTK_DATA_URI}/corpora/conll2007.zip -> nltk-conll2007.zip
		${NLTK_DATA_URI}/corpora/crubadan.zip -> nltk-crubadan.zip
		${NLTK_DATA_URI}/corpora/dependency_treebank.zip -> nltk-dependency_treebank.zip
		${NLTK_DATA_URI}/corpora/dolch.zip -> nltk-dolch.zip
		${NLTK_DATA_URI}/corpora/english_wordnet.zip -> nltk-english_wordnet.zip
		${NLTK_DATA_URI}/corpora/europarl_raw.zip -> nltk-europarl_raw.zip
		${NLTK_DATA_URI}/corpora/extended_omw.zip -> nltk-extended_omw.zip
		${NLTK_DATA_URI}/corpora/floresta.zip -> nltk-floresta.zip
		${NLTK_DATA_URI}/corpora/framenet_v15.zip -> nltk-framenet_v15.zip
		${NLTK_DATA_URI}/corpora/framenet_v17.zip -> nltk-framenet_v17.zip
		${NLTK_DATA_URI}/corpora/gazetteers.zip -> nltk-gazetteers.zip
		${NLTK_DATA_URI}/corpora/genesis.zip -> nltk-genesis.zip
		${NLTK_DATA_URI}/corpora/gutenberg.zip -> nltk-gutenberg.zip
		${NLTK_DATA_URI}/corpora/ieer.zip -> nltk-ieer.zip
		${NLTK_DATA_URI}/corpora/inaugural.zip -> nltk-inaugural.zip
		${NLTK_DATA_URI}/corpora/indian.zip -> nltk-indian.zip
		${NLTK_DATA_URI}/corpora/jeita.zip -> nltk-jeita.zip
		${NLTK_DATA_URI}/corpora/kimmo.zip -> nltk-kimmo.zip
		${NLTK_DATA_URI}/corpora/knbc.zip -> nltk-knbc.zip
		${NLTK_DATA_URI}/corpora/lin_thesaurus.zip -> nltk-lin_thesaurus.zip
		${NLTK_DATA_URI}/corpora/mac_morpho.zip -> nltk-mac_morpho.zip
		${NLTK_DATA_URI}/corpora/machado.zip -> nltk-machado.zip
		${NLTK_DATA_URI}/corpora/masc_tagged.zip -> nltk-masc_tagged.zip
		${NLTK_DATA_URI}/corpora/mock_corpus.zip -> nltk-mock_corpus.zip
		${NLTK_DATA_URI}/corpora/movie_reviews.zip -> nltk-movie_reviews.zip
		${NLTK_DATA_URI}/corpora/mte_teip5.zip -> nltk-mte_teip5.zip
		${NLTK_DATA_URI}/corpora/names.zip -> nltk-names.zip
		${NLTK_DATA_URI}/corpora/nombank.1.0.zip -> nltk-nombank.1.0.zip
		${NLTK_DATA_URI}/corpora/nonbreaking_prefixes.zip -> nltk-nonbreaking_prefixes.zip
		${NLTK_DATA_URI}/corpora/nps_chat.zip -> nltk-nps_chat.zip
		${NLTK_DATA_URI}/corpora/omw-1.4.zip -> nltk-omw-1.4.zip
		${NLTK_DATA_URI}/corpora/omw.zip -> nltk-omw.zip
		${NLTK_DATA_URI}/corpora/opinion_lexicon.zip -> nltk-opinion_lexicon.zip
		${NLTK_DATA_URI}/corpora/panlex_swadesh.zip -> nltk-panlex_swadesh.zip
		${NLTK_DATA_URI}/corpora/paradigms.zip -> nltk-paradigms.zip
		${NLTK_DATA_URI}/corpora/pe08.zip -> nltk-pe08.zip
		${NLTK_DATA_URI}/corpora/pil.zip -> nltk-pil.zip
		${NLTK_DATA_URI}/corpora/pl196x.zip -> nltk-pl196x.zip
		${NLTK_DATA_URI}/corpora/ppattach.zip -> nltk-ppattach.zip
		${NLTK_DATA_URI}/corpora/problem_reports.zip -> nltk-problem_reports.zip
		${NLTK_DATA_URI}/corpora/product_reviews_1.zip -> nltk-product_reviews_1.zip
		${NLTK_DATA_URI}/corpora/product_reviews_2.zip -> nltk-product_reviews_2.zip
		${NLTK_DATA_URI}/corpora/propbank.zip -> nltk-propbank.zip
		${NLTK_DATA_URI}/corpora/pros_cons.zip -> nltk-pros_cons.zip
		${NLTK_DATA_URI}/corpora/ptb.zip -> nltk-ptb.zip
		${NLTK_DATA_URI}/corpora/qc.zip -> nltk-qc.zip
		${NLTK_DATA_URI}/corpora/reuters.zip -> nltk-reuters.zip
		${NLTK_DATA_URI}/corpora/rte.zip -> nltk-rte.zip
		${NLTK_DATA_URI}/corpora/semcor.zip -> nltk-semcor.zip
		${NLTK_DATA_URI}/corpora/senseval.zip -> nltk-senseval.zip
		${NLTK_DATA_URI}/corpora/sentence_polarity.zip -> nltk-sentence_polarity.zip
		${NLTK_DATA_URI}/corpora/sentiwordnet.zip -> nltk-sentiwordnet.zip
		${NLTK_DATA_URI}/corpora/shakespeare.zip -> nltk-shakespeare.zip
		${NLTK_DATA_URI}/corpora/sinica_treebank.zip -> nltk-sinica_treebank.zip
		${NLTK_DATA_URI}/corpora/smultron.zip -> nltk-smultron.zip
		${NLTK_DATA_URI}/corpora/state_union.zip -> nltk-state_union.zip
		${NLTK_DATA_URI}/corpora/stopwords.zip -> nltk-stopwords.zip
		${NLTK_DATA_URI}/corpora/subjectivity.zip -> nltk-subjectivity.zip
		${NLTK_DATA_URI}/corpora/swadesh.zip -> nltk-swadesh.zip
		${NLTK_DATA_URI}/corpora/switchboard.zip -> nltk-switchboard.zip
		${NLTK_DATA_URI}/corpora/timit.zip -> nltk-timit.zip
		${NLTK_DATA_URI}/corpora/toolbox.zip -> nltk-toolbox.zip
		${NLTK_DATA_URI}/corpora/treebank.zip -> nltk-treebank.zip
		${NLTK_DATA_URI}/corpora/twitter_samples.zip -> nltk-twitter_samples.zip
		${NLTK_DATA_URI}/corpora/udhr.zip -> nltk-udhr.zip
		${NLTK_DATA_URI}/corpora/udhr2.zip -> nltk-udhr2.zip
		${NLTK_DATA_URI}/corpora/unicode_samples.zip -> nltk-unicode_samples.zip
		${NLTK_DATA_URI}/corpora/universal_treebanks_v20.zip -> nltk-universal_treebanks_v20.zip
		${NLTK_DATA_URI}/corpora/verbnet.zip -> nltk-verbnet.zip
		${NLTK_DATA_URI}/corpora/verbnet3.zip -> nltk-verbnet3.zip
		${NLTK_DATA_URI}/corpora/webtext.zip -> nltk-webtext.zip
		${NLTK_DATA_URI}/corpora/wordnet.zip -> nltk-wordnet.zip
		${NLTK_DATA_URI}/corpora/wordnet2021.zip -> nltk-wordnet2021.zip
		${NLTK_DATA_URI}/corpora/wordnet2022.zip -> nltk-wordnet2022.zip
		${NLTK_DATA_URI}/corpora/wordnet31.zip -> nltk-wordnet31.zip
		${NLTK_DATA_URI}/corpora/wordnet_ic.zip -> nltk-wordnet_ic.zip
		${NLTK_DATA_URI}/corpora/words.zip -> nltk-words.zip
		${NLTK_DATA_URI}/corpora/ycoe.zip -> nltk-ycoe.zip"
)

# Grammars
nltk_data_grammars? (
	SRC_URI+=" ${NLTK_DATA_URI}/grammars/basque_grammars.zip -> nltk-basque_grammars.zip
		${NLTK_DATA_URI}/grammars/book_grammars.zip -> nltk-book_grammars.zip
		${NLTK_DATA_URI}/grammars/large_grammars.zip -> nltk-large_grammars.zip
		${NLTK_DATA_URI}/grammars/sample_grammars.zip -> nltk-sample_grammars.zip
		${NLTK_DATA_URI}/grammars/spanish_grammars.zip -> nltk-spanish_grammars.zip"
)

# Help
nltk_data_help? (
	SRC_URI+=" ${NLTK_DATA_URI}/help/tagsets.zip -> nltk-tagsets.zip
		${NLTK_DATA_URI}/help/tagsets_json.zip -> nltk-tagsets_json.zip"
)

# Misc
nltk_data_misc? (
	SRC_URI+=" ${NLTK_DATA_URI}/misc/mwa_ppdb.zip -> nltk-mwa_ppdb.zip
		${NLTK_DATA_URI}/misc/perluniprops.zip -> nltk-perluniprops.zip"
)

# Models
nltk_data_models? (
	SRC_URI+=" ${NLTK_DATA_URI}/models/bllip_wsj_no_aux.zip -> nltk-bllip_wsj_no_aux.zip
		${NLTK_DATA_URI}/models/moses_sample.zip -> nltk-moses_sample.zip
		${NLTK_DATA_URI}/models/wmt15_eval.zip -> nltk-wmt15_eval.zip
		${NLTK_DATA_URI}/models/word2vec_sample.zip -> nltk-word2vec_sample.zip"
)

# Sentiment
nltk_data_sentiment? (
	SRC_URI+=" ${NLTK_DATA_URI}/sentiment/vader_lexicon.zip -> nltk-vader_lexicon.zip"
)

# Stemmers
nltk_data_stemmers? (
	SRC_URI+=" ${NLTK_DATA_URI}/stemmers/porter_test.zip -> nltk-porter_test.zip
		${NLTK_DATA_URI}/stemmers/rslp.zip -> nltk-rslp.zip
		${NLTK_DATA_URI}/stemmers/snowball_data.zip -> nltk-snowball_data.zip"
)

# Taggers
nltk_data_taggers? (
	SRC_URI+=" ${NLTK_DATA_URI}/taggers/averaged_perceptron_tagger.zip -> nltk-averaged_perceptron_tagger.zip
		${NLTK_DATA_URI}/taggers/averaged_perceptron_tagger_eng.zip -> nltk-averaged_perceptron_tagger_eng.zip
		${NLTK_DATA_URI}/taggers/averaged_perceptron_tagger_ru.zip -> nltk-averaged_perceptron_tagger_ru.zip
		${NLTK_DATA_URI}/taggers/averaged_perceptron_tagger_rus.zip -> nltk-averaged_perceptron_tagger_rus.zip
		${NLTK_DATA_URI}/taggers/maxent_treebank_pos_tagger.zip -> nltk-maxent_treebank_pos_tagger.zip
		${NLTK_DATA_URI}/taggers/maxent_treebank_pos_tagger_tab.zip -> nltk-maxent_treebank_pos_tagger_tab.zip
		${NLTK_DATA_URI}/taggers/universal_tagset.zip -> nltk-universal_tagset.zip"
)

RDEPEND="
	dev-python/click[${PYTHON_USEDEP}]
	dev-python/joblib[${PYTHON_USEDEP}]
	dev-python/regex[${PYTHON_USEDEP}]
	dev-python/tqdm[${PYTHON_USEDEP}]
"

BDEPEND="
	app-arch/unzip
"

distutils_enable_tests pytest

# Map category name to subdirectory under nltk_data
_setup_nltk_data_map() {
	:
}

python_install_all() {
	distutils-r1_python_install_all

	local cat subdir zips
	for cat in tokenizers chunkers corpora grammars help misc models sentiment stemmers taggers; do
		if ! use "nltk_data_${cat}"; then
			continue
		fi

		case "${cat}" in
			tokenizers) subdir="tokenizers"; zips="punkt.zip punkt_tab.zip" ;;
			chunkers)    subdir="chunkers";    zips="maxent_ne_chunker.zip maxent_ne_chunker_tab.zip" ;;
			corpora)     subdir="corpora";     zips="abc.zip alpino.zip bcp47.zip biocreative_ppi.zip brown.zip brown_tei.zip cess_cat.zip cess_esp.zip chat80.zip city_database.zip cmudict.zip comparative_sentences.zip comtrans.zip conll2000.zip conll2002.zip conll2007.zip crubadan.zip dependency_treebank.zip dolch.zip english_wordnet.zip europarl_raw.zip extended_omw.zip floresta.zip framenet_v15.zip framenet_v17.zip gazetteers.zip genesis.zip gutenberg.zip ieer.zip inaugural.zip indian.zip jeita.zip kimmo.zip knbc.zip lin_thesaurus.zip mac_morpho.zip machado.zip masc_tagged.zip mock_corpus.zip movie_reviews.zip mte_teip5.zip names.zip nombank.1.0.zip nonbreaking_prefixes.zip nps_chat.zip omw-1.4.zip omw.zip opinion_lexicon.zip panlex_swadesh.zip paradigms.zip pe08.zip pil.zip pl196x.zip ppattach.zip problem_reports.zip product_reviews_1.zip product_reviews_2.zip propbank.zip pros_cons.zip ptb.zip qc.zip reuters.zip rte.zip semcor.zip senseval.zip sentence_polarity.zip sentiwordnet.zip shakespeare.zip sinica_treebank.zip smultron.zip state_union.zip stopwords.zip subjectivity.zip swadesh.zip switchboard.zip timit.zip toolbox.zip treebank.zip twitter_samples.zip udhr.zip udhr2.zip unicode_samples.zip universal_treebanks_v20.zip verbnet.zip verbnet3.zip webtext.zip wordnet.zip wordnet2021.zip wordnet2022.zip wordnet31.zip wordnet_ic.zip words.zip ycoe.zip" ;;
			grammars)    subdir="grammars";    zips="basque_grammars.zip book_grammars.zip large_grammars.zip sample_grammars.zip spanish_grammars.zip" ;;
			help)        subdir="help";        zips="tagsets.zip tagsets_json.zip" ;;
			misc)        subdir="misc";        zips="mwa_ppdb.zip perluniprops.zip" ;;
			models)      subdir="models";      zips="bllip_wsj_no_aux.zip moses_sample.zip wmt15_eval.zip word2vec_sample.zip" ;;
			sentiment)   subdir="sentiment";   zips="vader_lexicon.zip" ;;
			stemmers)    subdir="stemmers";    zips="porter_test.zip rslp.zip snowball_data.zip" ;;
			taggers)     subdir="taggers";     zips="averaged_perceptron_tagger.zip averaged_perceptron_tagger_eng.zip averaged_perceptron_tagger_ru.zip averaged_perceptron_tagger_rus.zip maxent_treebank_pos_tagger.zip maxent_treebank_pos_tagger_tab.zip universal_tagset.zip" ;;
		esac

		einfo "Installing NLTK ${cat} data"
		dodir "/usr/share/nltk_data/${subdir}"
		for zipname in ${zips}; do
			unzip -qo "${DISTDIR}/nltk-${zipname}" \
				-d "${ED}/usr/share/nltk_data/${subdir}" || die
		done
	done
}
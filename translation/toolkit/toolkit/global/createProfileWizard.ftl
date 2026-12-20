# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .style = min-width: 45em; min-height: 32em;
    .title = Профильді жасау шебері

## First wizard page

create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Кіріспе
       *[other] { create-profile-window2.title } — қош келдіңіз!
    }
profile-creation-explanation-1 = { -brand-short-name } қолданбасы баптауларыңыз туралы ақпаратты жеке профиліңізде сақтайды.
profile-creation-explanation-2 = { -brand-short-name } қолданбасының осы данасын басқа пайдаланушылармен бірге қолдансаңыз, әркімнің дерегін бөлек сақтау үшін профильдерді пайдалануға болады. Ол үшін әр пайдаланушы өз профилін жасауы керек.
profile-creation-explanation-3 = { -brand-short-name } қолданбасының осы данасын жалғыз өзіңіз қолдансаңыз да, кемінде бір профиліңіз болуы керек. Әр түрлі баптауларды сақтау үшін бірнеше профиль жасай аласыз. Мысалы, жұмысқа және жеке істерге бөлек профиль қолдана аласыз.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Профиль жасауды бастау үшін «Жалғастыру» батырмасын басыңыз.
       *[other] Профиль жасауды бастау үшін «Келесі» батырмасын басыңыз.
    }

## Second wizard page

create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Қорытынды
       *[other] { create-profile-window2.title } — аяқтау
    }
profile-creation-intro = Бірнеше профиль жасасаңыз, оларды аттары бойынша ажырата аласыз. Ұсынылған атты қолданыңыз немесе өзіңіз басқа ат беріңіз.
profile-prompt = Жаңа профильдің атын енгізіңіз:
    .accesskey = а
profile-default-name =
    .value = Әдепкі пайдаланушы
profile-directory-explanation = Баптауларыңыз бен басқа деректеріңіз мына бумада сақталады:
create-profile-choose-folder =
    .label = Буманы таңдау…
    .accesskey = т
create-profile-use-default =
    .label = Әдепкі буманы қолдану
    .accesskey = б

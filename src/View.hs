module View where

import           Miso
import           Types

viewModel :: Model -> View Action
viewModel m = section_
  [ class_ "section" ]
  [ link_
    [ rel_ "stylesheet"
    , href_ "https://cdn.jsdelivr.net/npm/bulma@0.8.0/css/bulma.min.css"
    ]
  , h1_ [class_ "title is-4"] [text "Haskell Editor Setup"]
  , form_
    []
    [ div_
      [ class_ "field" ]
      [ label_ [class_ "label"] [text "Editor / IDE"]
      , div_
        [class_ "control"]
        [ label_
          [class_ "radio"]
          [ input_
            [ type_ "radio"
            , name_ "editor"
            , checked_ (_editorOrIde m == Atom)
            , onChecked (SetEditorOrIde Atom)
            ]
          , "Atom"
          ]
        , label_
          [class_ "radio"]
          [ input_
            [ type_ "radio"
            , name_ "editor"
            , checked_ (_editorOrIde m == VisualStudioCode)
            , onChecked (SetEditorOrIde VisualStudioCode)
            , disabled_ True
            ]
          , "Visual Studio Code"
          ]
        , label_
          [class_ "radio"]
          [ input_
            [ type_ "radio"
            , name_ "editor"
            , checked_ (_editorOrIde m == IntelliJIdeaCommunity)
            , onChecked (SetEditorOrIde IntelliJIdeaCommunity)
            , disabled_ True
            ]
          , "IntelliJ IDEA Community"
          ]
        , label_
          [class_ "radio"]
          [ input_
            [ type_ "radio"
            , name_ "editor"
            , checked_ (_editorOrIde m == SublimeText3)
            , onChecked (SetEditorOrIde SublimeText3)
            , disabled_ True
            ]
          , "Sublime Text 3"
          ]
        , label_
          [class_ "radio"]
          [ input_
            [ type_ "radio"
            , name_ "editor"
            , checked_ (_editorOrIde m == Leksah)
            , onChecked (SetEditorOrIde Leksah)
            , disabled_ True
            ]
          , "Leksah"
          ]
        ]
      ]
    , div_
      [ class_ "field" ]
      [ label_ [class_ "label"] [text "Output"]
      , div_
        [ class_ "control" ]
        [ textarea_
          [ class_ "textarea is-family-monospace"
          , rows_ "12"
          , disabled_ True
          ]
          [ text $ _log m ]
        ]
      ]
    , div_
      [ class_ "field" ]
      [ label_
        [class_ "checkbox"]
        [ input_
          [ type_ "checkbox"
          , name_ "run"
          , checked_ (_runConfigure m)
          , onChecked SetRun
          ]
        , " Run after installing"
        ]
      ]
    , div_
      [ class_ "field" ]
      [ div_
        [ class_ "control" ]
        [ button_ [clickHandler Install, class_ "button is-primary"] [text "Install"] ]
      ]
    ]
  ]

clickHandler :: action -> Attribute action
clickHandler action =
  onWithOptions (defaultOptions { preventDefault = True }) "click" emptyDecoder
    $ \() -> action

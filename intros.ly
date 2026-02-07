\version "2.24.2"

#(set-global-staff-size 14)

\header { }

\paper {
  top-margin = 10\mm
  bottom-margin = 10\mm
}

\layout {
  indent = 0\mm
  short-indent = 0\mm
  \context {
    \Staff
    \remove "Clef_engraver"
    \remove "Time_signature_engraver"
  }
}

introOne = \relative c'' {
  \key c \major
  \time 16/4
  a8 
  g g g a g g g a
  g f e d c4 
}

introTwo = \relative c'' {
  \key c \major
  \time 16/4
  c8 c b b b2 g8 a b c4 
}

introThree = \relative c''' {
  \key c \major
  \time 4/4
  g2.^\markup "0" g8^\markup "0" g^\markup "0"
  g2.^\markup "0" g8^\markup "0" g^\markup "0"
  g4^\markup "0" f4^\markup "1" d^\markup "1" b^\markup "2" g^\markup "0"
}

introUsMestreech = \relative c'' {
  \key f \major
  \time 4/4
  a8 a c c bes a bes c |
}

introGeinLeefste = \relative c'' {
  \key c \major
  \time 4/4
  r4 c4 b a | b4. b8 b2 | 
  r8 b8 b b c4 d | c
}

introTantNeske = \relative c' {
  \key c \major
  \time 4/4
  g8 fis f e d d e f | fis g4 r4 r4 |
}

introPakUuchVas = \relative c' {
  \key f \major
  \time 4/4
  c8 c c b b b c4 r4 |
}

\book {
  \markup {
    \column {
      \line { \bold "2026" }
      \vspace #1
      \fill-line {
        \column {
          \line { \bold "1-01 (C) - De Zaate Herremenie" }
          \score { \new Staff { \introOne } }
          \vspace #1
          \line { \bold "1-02 (C) - Hand aon hand" }
          \score { \new Staff { \introTwo } }
          \vspace #1
          \line { \bold "1-03 (C) - Meidskes" }
          \score { \new Staff { \introThree } }
          \vspace #1
          \line { \bold "1-04 (F) - Jao us Mestreech" }
          \score { \new Staff { \introUsMestreech } }
          \vspace #1
          \line { \bold "1-05 (C) - Ich höb gein leefste" }
          \score { \new Staff { \introGeinLeefste } }
          \vspace #1
          \line { \bold "1-06 (C) - Tant Neske" }
          \vspace #1
          \line { \bold "1-07 (F) - Pak uuch vas" }
        }
        \hspace #2
        \column {
          \line { \bold "2-08 (C) - Over and out" }
          \vspace #1
          \line { \bold "2-09 (C) - Norman" }
          \vspace #1
          \line { \bold "2-10 (C) - Tipperary" }
          \vspace #1
          \line { \bold "2-11 (C) - Those were the days" }
          \vspace #1
          \line { \bold "2-12 (C) - Spaonse gitare" }
          \vspace #1
          \line { \bold "2-13 (F) - You are my sunshine" }
          \vspace #1
          \vspace #1
          \line { \bold "3-14 (C) - Verrekespuu" }
          \vspace #1
          \line { \bold "3-15 (C) - Boe boe boe" }
          \vspace #1
          \line { \bold "3-16 (C) - Boe de brouwer is" }
          \vspace #1
          \line { \bold "3-17 (C) - Diech bis op de köpke gevalle" }
          \vspace #1
          \line { \bold "3-18 (C) - Sjiet aon de luij" }
        }
      }
      \vspace #2
      \fill-line {
        \center-column {
          \with-url "https://kzbbnodd.home.xs4all.nl/index.htm"
          \epsfile #X #30 #"assets/qr-kzbbnodd.eps"
          \vspace #0.5
          \line { \fontsize #-2 "https://kzbbnodd.home.xs4all.nl/index.htm" }
        }
        \center-column {
          \with-url "https://github.com/DreiDoag/repertoire/tree/main/output"
          \epsfile #X #30 #"assets/qr-github.eps"
          \vspace #0.5
          \line { \fontsize #-2 "https://github.com/DreiDoag/repertoire/tree/main/output" }
        }
      }
    }
  }
}

\book {
  \bookOutputSuffix "midi"
  \score { \new Staff { \introOne } \midi { } }
  \score { \new Staff { \introTwo } \midi { } }
  \score { \new Staff { \introThree } \midi { } }
  \score { \new Staff { \introUsMestreech } \midi { } }
  \score { \new Staff { \introGeinLeefste } \midi { } }
}

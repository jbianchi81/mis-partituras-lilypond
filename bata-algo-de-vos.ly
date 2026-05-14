\version "2.24"

platos = \drummode {
  \repeat percent 3 { r1 }
  r1
  \repeat percent 4 { r1 }
  cymc1^"crash"
  \repeat percent 3 { r1 }
  \repeat volta 2 {
    \repeat percent 2 {
      \repeat unfold 16 { hh8 } 
      cymc1
      cymc4. cymc8~ cymc2
    }
    \repeat percent 2 {
      cymc1
      r1
      r1
      cymc4. cymc8~ cymc2
    }
    cymc1
  }
  \alternative {
    { r1 }
    { r1 }
  }
  \repeat percent 7 {
    \repeat unfold 8 { cymr8 }
  }
  cymr8 cymr8 cymr8 cymr8 cymr8 cymr8 r4
  \repeat percent 4 { cymc8. cymc8. cymc8 hhho8 hhho8 hhho8 hhho8 }
  \repeat percent 6 {
    \repeat unfold 8 { cymr8 }
  }
  cymc8. cymc8. cymc8. cymc8.~ cymc4
  r1
} 

tachos = \drummode {
  \repeat percent 3 {
    r1
  }
  r2 r4. sn16 sn
  \repeat percent 4 { sn16-> sn sn sn sn sn sn-> sn sn sn sn sn sn-> sn \repeat tremolo 4 { sn32 } }
  << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
  \repeat percent 3 { << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 } }
  \repeat volta 2 {
    \repeat percent 2 {
      \repeat unfold 8 { bd4 }
      << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 } 
      << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
    }
    \repeat percent 2 {
      << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
      << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
      << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
      << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
    }
    << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 }
    
  }
  \alternative {
    { << bd16 sn16-> >> sn sn sn sn sn << bd sn-> >> sn sn sn sn sn << bd sn-> >> sn \repeat tremolo 4 { sn32 } }
    { << bd16 sn16-> >> sn sn sn sn sn << bd8 sn8\<  >> sn sn sn sn\f }
  }
  \repeat percent 7 {
    bd8. bd8. bd8~ bd4 bd
  }      
  bd8. bd8. bd8~ bd8. bd16 \grace sn16 sn-> bd \grace sn16 sn8->
  \repeat percent 4 { sn8 bd16 sn8 bd16 sn8 r16 bd bd8 sn bd16 bd }
  \repeat percent 6 {
    bd8. bd8. bd8 tommh8. tomml16 toml4
  }
  bd8. bd8. bd8. bd8.~ bd4
  r1

}

\score {
  <<
    \new DrumStaff \with { instrumentName = "batería" }
    <<
      \new DrumVoice { \voiceOne \platos }
      \new DrumVoice { \voiceTwo \tachos }
    >>
  >>
  \layout { }
  \midi { \tempo 4 = 90 }
}

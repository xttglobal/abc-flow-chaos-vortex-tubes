/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-366621168871 : ℚ) / 1152921504606846976, (183310584885 : ℚ) / 576460752303423488⟩, ⟨(-201484841087 : ℚ) / 1152921504606846976, (201484841105 : ℚ) / 1152921504606846976⟩, ⟨(-47966198889 : ℚ) / 576460752303423488, (95932397767 : ℚ) / 1152921504606846976⟩], ![⟨(-3314588309383 : ℚ) / 1152921504606846976, (3314588307075 : ℚ) / 1152921504606846976⟩, ⟨(-1566386171155 : ℚ) / 1152921504606846976, (97899135699 : ℚ) / 72057594037927936⟩, ⟨(-704030791665 : ℚ) / 1152921504606846976, (22000962239 : ℚ) / 36028797018963968⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state105, box105⟩

end ABCFlow.Leg3Tangent.Q3

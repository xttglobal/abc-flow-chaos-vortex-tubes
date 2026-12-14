/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-6712648857 : ℚ) / 1152921504606846976, (6712648817 : ℚ) / 1152921504606846976⟩, ⟨(-7833600199 : ℚ) / 1152921504606846976, (1958400075 : ℚ) / 288230376151711744⟩, ⟨(-19332211 : ℚ) / 36028797018963968, (309315371 : ℚ) / 576460752303423488⟩], ![⟨(-7758619183 : ℚ) / 72057594037927936, (15517238367 : ℚ) / 144115188075855872⟩, ⟨(-125235737445 : ℚ) / 1152921504606846976, (62617868749 : ℚ) / 576460752303423488⟩, ⟨(-9934704159 : ℚ) / 1152921504606846976, (9934704151 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state90, box90⟩

end ABCFlow.Leg6Tangent.Q2

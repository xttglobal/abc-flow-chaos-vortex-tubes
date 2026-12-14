/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State188
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box188 : Fin 2 → JetChecker.Box := ![![⟨(-11204745896145 : ℚ) / 576460752303423488, (11204745898467 : ℚ) / 576460752303423488⟩, ⟨(-1307691416119 : ℚ) / 576460752303423488, (2615382832247 : ℚ) / 1152921504606846976⟩, ⟨(-779680190899 : ℚ) / 576460752303423488, (1559360381817 : ℚ) / 1152921504606846976⟩], ![⟨(-122252628946819 : ℚ) / 1152921504606846976, (30563157235533 : ℚ) / 288230376151711744⟩, ⟨(-13003735328025 : ℚ) / 1152921504606846976, (6501867664015 : ℚ) / 576460752303423488⟩, ⟨(-7632730177997 : ℚ) / 1152921504606846976, (954091272247 : ℚ) / 144115188075855872⟩]]

def state188 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state188, box188⟩

end ABCFlow.Leg6Tangent.Q1

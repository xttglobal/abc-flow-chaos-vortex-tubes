/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-746929 : ℚ) / 144115188075855872, (1493853 : ℚ) / 288230376151711744⟩, ⟨(-1755541 : ℚ) / 576460752303423488, (877765 : ℚ) / 288230376151711744⟩, ⟨(-62927 : ℚ) / 72057594037927936, (1006831 : ℚ) / 1152921504606846976⟩], ![⟨(-689107543 : ℚ) / 576460752303423488, (689107539 : ℚ) / 576460752303423488⟩, ⟨(-738633813 : ℚ) / 1152921504606846976, (369316901 : ℚ) / 576460752303423488⟩, ⟨(-149703085 : ℚ) / 1152921504606846976, (149703085 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state32, box32⟩

end ABCFlow.Leg4Tangent.Q0

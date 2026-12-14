/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-281355398223 : ℚ) / 72057594037927936, (1125421592191 : ℚ) / 288230376151711744⟩, ⟨(-436607857451 : ℚ) / 576460752303423488, (109151964363 : ℚ) / 144115188075855872⟩, ⟨(-69138680825 : ℚ) / 288230376151711744, (276554723299 : ℚ) / 1152921504606846976⟩], ![⟨(-15365835448921 : ℚ) / 576460752303423488, (15365835449813 : ℚ) / 576460752303423488⟩, ⟨(-5833008041383 : ℚ) / 1152921504606846976, (5833008041381 : ℚ) / 1152921504606846976⟩, ⟨(-227055524443 : ℚ) / 144115188075855872, (1816444195541 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state126, box126⟩

end ABCFlow.Leg4Tangent.Q3

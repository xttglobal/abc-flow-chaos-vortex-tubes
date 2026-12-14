/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-38437000429 : ℚ) / 288230376151711744, (153748001925 : ℚ) / 1152921504606846976⟩, ⟨(-4062464927 : ℚ) / 72057594037927936, (8124929855 : ℚ) / 144115188075855872⟩, ⟨(-38884903883 : ℚ) / 576460752303423488, (4860612985 : ℚ) / 72057594037927936⟩], ![⟨(-585587697551 : ℚ) / 576460752303423488, (1171175395435 : ℚ) / 1152921504606846976⟩, ⟨(-471551663913 : ℚ) / 1152921504606846976, (58943957989 : ℚ) / 144115188075855872⟩, ⟨(-563352343321 : ℚ) / 1152921504606846976, (563352343331 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state82, box82⟩

end ABCFlow.Leg8Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-360486698611 : ℚ) / 576460752303423488, (180243350639 : ℚ) / 288230376151711744⟩, ⟨(-28102377645 : ℚ) / 576460752303423488, (28102377721 : ℚ) / 576460752303423488⟩, ⟨(-37127648901 : ℚ) / 1152921504606846976, (18563824451 : ℚ) / 576460752303423488⟩], ![⟨(-5654443029807 : ℚ) / 576460752303423488, (11308886058799 : ℚ) / 1152921504606846976⟩, ⟨(-125113023539 : ℚ) / 288230376151711744, (500452094155 : ℚ) / 1152921504606846976⟩, ⟨(-237310993603 : ℚ) / 1152921504606846976, (237310993601 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state126, box126⟩

end ABCFlow.Leg6Tangent.Q0

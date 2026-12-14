/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-393063527713 : ℚ) / 576460752303423488, (786127062989 : ℚ) / 1152921504606846976⟩, ⟨(-15246261657 : ℚ) / 576460752303423488, (15246261743 : ℚ) / 576460752303423488⟩, ⟨(-19286462817 : ℚ) / 1152921504606846976, (19286462819 : ℚ) / 1152921504606846976⟩], ![⟨(-12537655574451 : ℚ) / 1152921504606846976, (12537655578961 : ℚ) / 1152921504606846976⟩, ⟨(-330043148065 : ℚ) / 1152921504606846976, (2578462095 : ℚ) / 9007199254740992⟩, ⟨(-31741931099 : ℚ) / 288230376151711744, (126967724397 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state122, box122⟩

end ABCFlow.Leg6Tangent.Q2

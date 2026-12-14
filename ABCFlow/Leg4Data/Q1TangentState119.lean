/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1417763612569 : ℚ) / 1152921504606846976, (1417763613961 : ℚ) / 1152921504606846976⟩, ⟨(-471067013353 : ℚ) / 576460752303423488, (471067013363 : ℚ) / 576460752303423488⟩, ⟨(-383387042137 : ℚ) / 1152921504606846976, (191693521073 : ℚ) / 576460752303423488⟩], ![⟨(-4890333080997 : ℚ) / 576460752303423488, (2445166540053 : ℚ) / 288230376151711744⟩, ⟨(-6291669604667 : ℚ) / 1152921504606846976, (6291669604665 : ℚ) / 1152921504606846976⟩, ⟨(-628504841031 : ℚ) / 288230376151711744, (2514019364129 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state119, box119⟩

end ABCFlow.Leg4Tangent.Q1

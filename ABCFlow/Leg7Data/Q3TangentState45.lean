/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-38210535 : ℚ) / 288230376151711744, (76421037 : ℚ) / 576460752303423488⟩, ⟨(-33782077 : ℚ) / 1152921504606846976, (16891035 : ℚ) / 576460752303423488⟩, ⟨(-6090033 : ℚ) / 288230376151711744, (6090033 : ℚ) / 288230376151711744⟩], ![⟨(-16244931897 : ℚ) / 1152921504606846976, (16244932127 : ℚ) / 1152921504606846976⟩, ⟨(-434306381 : ℚ) / 288230376151711744, (1737225535 : ℚ) / 1152921504606846976⟩, ⟨(-381096201 : ℚ) / 576460752303423488, (381096201 : ℚ) / 576460752303423488⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state45, box45⟩

end ABCFlow.Leg7Tangent.Q3

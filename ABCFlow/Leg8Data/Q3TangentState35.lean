/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-8233831 : ℚ) / 576460752303423488, (16467671 : ℚ) / 1152921504606846976⟩, ⟨(-894797 : ℚ) / 144115188075855872, (7158389 : ℚ) / 1152921504606846976⟩, ⟨(-651659 : ℚ) / 288230376151711744, (651659 : ℚ) / 288230376151711744⟩], ![⟨(-1300016415 : ℚ) / 576460752303423488, (2600032849 : ℚ) / 1152921504606846976⟩, ⟨(-237162005 : ℚ) / 288230376151711744, (474324015 : ℚ) / 576460752303423488⟩, ⟨(-225128337 : ℚ) / 1152921504606846976, (225128337 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state35, box35⟩

end ABCFlow.Leg8Tangent.Q3

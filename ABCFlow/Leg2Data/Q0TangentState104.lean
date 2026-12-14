/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-106064474795 : ℚ) / 288230376151711744, (424257898463 : ℚ) / 1152921504606846976⟩, ⟨(-101676469169 : ℚ) / 576460752303423488, (101676469163 : ℚ) / 576460752303423488⟩, ⟨(-90987236071 : ℚ) / 1152921504606846976, (45493618037 : ℚ) / 576460752303423488⟩], ![⟨(-3591891769243 : ℚ) / 1152921504606846976, (3591891769757 : ℚ) / 1152921504606846976⟩, ⟨(-740686325999 : ℚ) / 576460752303423488, (740686325981 : ℚ) / 576460752303423488⟩, ⟨(-625083949595 : ℚ) / 1152921504606846976, (625083949605 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state104, box104⟩

end ABCFlow.Leg2Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-473147301987 : ℚ) / 1152921504606846976, (473147302135 : ℚ) / 1152921504606846976⟩, ⟨(-268834862095 : ℚ) / 1152921504606846976, (33604357761 : ℚ) / 144115188075855872⟩, ⟨(-66690275707 : ℚ) / 576460752303423488, (133380551417 : ℚ) / 1152921504606846976⟩], ![⟨(-3892648093281 : ℚ) / 1152921504606846976, (973162023405 : ℚ) / 288230376151711744⟩, ⟨(-1888854258427 : ℚ) / 1152921504606846976, (944427129223 : ℚ) / 576460752303423488⟩, ⟨(-884045420159 : ℚ) / 1152921504606846976, (110505677519 : ℚ) / 144115188075855872⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state107, box107⟩

end ABCFlow.Leg4Tangent.Q2

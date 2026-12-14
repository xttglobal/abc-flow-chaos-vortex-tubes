/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-508807752349 : ℚ) / 1152921504606846976, (508807751443 : ℚ) / 1152921504606846976⟩, ⟨(-31178511867 : ℚ) / 576460752303423488, (62357023717 : ℚ) / 1152921504606846976⟩, ⟨(-43070793973 : ℚ) / 1152921504606846976, (43070793987 : ℚ) / 1152921504606846976⟩], ![⟨(-4742038714121 : ℚ) / 1152921504606846976, (1185509679349 : ℚ) / 288230376151711744⟩, ⟨(-68570640377 : ℚ) / 144115188075855872, (548565123019 : ℚ) / 1152921504606846976⟩, ⟨(-375002123783 : ℚ) / 1152921504606846976, (375002123779 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state94, box94⟩

end ABCFlow.Leg3Tangent.Q0

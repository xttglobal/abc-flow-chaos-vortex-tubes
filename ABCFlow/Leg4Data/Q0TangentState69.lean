/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-6788923445 : ℚ) / 576460752303423488, (6788922791 : ℚ) / 576460752303423488⟩, ⟨(-8560569031 : ℚ) / 576460752303423488, (17121138053 : ℚ) / 1152921504606846976⟩, ⟨(-7982096785 : ℚ) / 576460752303423488, (15964193573 : ℚ) / 1152921504606846976⟩], ![⟨(-213785704317 : ℚ) / 1152921504606846976, (213785703717 : ℚ) / 1152921504606846976⟩, ⟨(-142336466229 : ℚ) / 1152921504606846976, (142336466225 : ℚ) / 1152921504606846976⟩, ⟨(-131936849267 : ℚ) / 1152921504606846976, (131936849259 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state69, box69⟩

end ABCFlow.Leg4Tangent.Q0

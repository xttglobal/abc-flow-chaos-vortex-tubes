/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-90652718891 : ℚ) / 1152921504606846976, (45326359189 : ℚ) / 576460752303423488⟩, ⟨(-11068684755 : ℚ) / 288230376151711744, (22137369507 : ℚ) / 576460752303423488⟩, ⟨(-68105142491 : ℚ) / 1152921504606846976, (17026285621 : ℚ) / 288230376151711744⟩], ![⟨(-349365585477 : ℚ) / 576460752303423488, (349365585387 : ℚ) / 576460752303423488⟩, ⟨(-321445448389 : ℚ) / 1152921504606846976, (321445448385 : ℚ) / 1152921504606846976⟩, ⟨(-492959205421 : ℚ) / 1152921504606846976, (15404975169 : ℚ) / 36028797018963968⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state79, box79⟩

end ABCFlow.Leg8Tangent.Q2

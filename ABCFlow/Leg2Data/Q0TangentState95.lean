/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-150069555615 : ℚ) / 288230376151711744, (600278221335 : ℚ) / 1152921504606846976⟩, ⟨(-34429643683 : ℚ) / 576460752303423488, (17214821839 : ℚ) / 288230376151711744⟩, ⟨(-51192818829 : ℚ) / 1152921504606846976, (3199551177 : ℚ) / 72057594037927936⟩], ![⟨(-5228519467615 : ℚ) / 1152921504606846976, (1307129867105 : ℚ) / 288230376151711744⟩, ⟨(-562732228111 : ℚ) / 1152921504606846976, (562732228093 : ℚ) / 1152921504606846976⟩, ⟨(-206218161223 : ℚ) / 576460752303423488, (206218161229 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state95, box95⟩

end ABCFlow.Leg2Tangent.Q0

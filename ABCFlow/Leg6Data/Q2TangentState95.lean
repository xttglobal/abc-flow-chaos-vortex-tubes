/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-2782074555 : ℚ) / 288230376151711744, (11128298217 : ℚ) / 1152921504606846976⟩, ⟨(-6909427395 : ℚ) / 576460752303423488, (3454713741 : ℚ) / 288230376151711744⟩, ⟨(-163730635 : ℚ) / 576460752303423488, (163730633 : ℚ) / 576460752303423488⟩], ![⟨(-24713257365 : ℚ) / 144115188075855872, (197706058949 : ℚ) / 1152921504606846976⟩, ⟨(-110467188117 : ℚ) / 576460752303423488, (27616797041 : ℚ) / 144115188075855872⟩, ⟨(-5236510251 : ℚ) / 1152921504606846976, (2618255125 : ℚ) / 576460752303423488⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state95, box95⟩

end ABCFlow.Leg6Tangent.Q2

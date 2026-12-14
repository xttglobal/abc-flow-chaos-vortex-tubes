/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-5219 : ℚ) / 288230376151711744, (20875 : ℚ) / 1152921504606846976⟩, ⟨(-9445 : ℚ) / 576460752303423488, (9445 : ℚ) / 576460752303423488⟩, ⟨(-2133 : ℚ) / 144115188075855872, (2133 : ℚ) / 144115188075855872⟩], ![⟨(-4997767 : ℚ) / 1152921504606846976, (4997767 : ℚ) / 1152921504606846976⟩, ⟨(-1134423 : ℚ) / 288230376151711744, (4537691 : ℚ) / 1152921504606846976⟩, ⟨(-4100275 : ℚ) / 1152921504606846976, (1025069 : ℚ) / 288230376151711744⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state3, box3⟩

end ABCFlow.Leg2Tangent.Q3

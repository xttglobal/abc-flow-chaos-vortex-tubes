/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-646117 : ℚ) / 1152921504606846976, (646117 : ℚ) / 1152921504606846976⟩, ⟨(-262009 : ℚ) / 576460752303423488, (524013 : ℚ) / 1152921504606846976⟩, ⟨(-114443 : ℚ) / 1152921504606846976, (57221 : ℚ) / 576460752303423488⟩], ![⟨(-20056785 : ℚ) / 144115188075855872, (40113569 : ℚ) / 288230376151711744⟩, ⟨(-65112663 : ℚ) / 576460752303423488, (32556331 : ℚ) / 288230376151711744⟩, ⟨(-13642031 : ℚ) / 576460752303423488, (27284063 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state20, box20⟩

end ABCFlow.Leg2Tangent.Q1

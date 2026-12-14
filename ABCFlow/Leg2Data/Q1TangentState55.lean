/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-349323995 : ℚ) / 288230376151711744, (1397295277 : ℚ) / 1152921504606846976⟩, ⟨(-490373625 : ℚ) / 1152921504606846976, (490373621 : ℚ) / 1152921504606846976⟩, ⟨(-49652087 : ℚ) / 144115188075855872, (397216697 : ℚ) / 1152921504606846976⟩], ![⟨(-20566710177 : ℚ) / 288230376151711744, (5141677513 : ℚ) / 72057594037927936⟩, ⟨(-6274523649 : ℚ) / 1152921504606846976, (3137261823 : ℚ) / 576460752303423488⟩, ⟨(-576902925 : ℚ) / 144115188075855872, (4615223401 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state55, box55⟩

end ABCFlow.Leg2Tangent.Q1

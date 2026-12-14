/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-5930375687269 : ℚ) / 1152921504606846976, (5930375687443 : ℚ) / 1152921504606846976⟩, ⟨(-191240192099 : ℚ) / 288230376151711744, (764960768395 : ℚ) / 1152921504606846976⟩, ⟨(-107207481219 : ℚ) / 576460752303423488, (26801870305 : ℚ) / 144115188075855872⟩], ![⟨(-10097331244897 : ℚ) / 288230376151711744, (40389324980029 : ℚ) / 1152921504606846976⟩, ⟨(-5093801135227 : ℚ) / 1152921504606846976, (2546900567607 : ℚ) / 576460752303423488⟩, ⟨(-701339055079 : ℚ) / 576460752303423488, (701339055075 : ℚ) / 576460752303423488⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state129, box129⟩

end ABCFlow.Leg4Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-589663263203 : ℚ) / 1152921504606846976, (589663262173 : ℚ) / 1152921504606846976⟩, ⟨(-17687136061 : ℚ) / 288230376151711744, (17687136057 : ℚ) / 288230376151711744⟩, ⟨(-12876330855 : ℚ) / 288230376151711744, (51505323435 : ℚ) / 1152921504606846976⟩], ![⟨(-2734383376705 : ℚ) / 576460752303423488, (683595844641 : ℚ) / 144115188075855872⟩, ⟨(-75157213109 : ℚ) / 144115188075855872, (150314426219 : ℚ) / 288230376151711744⟩, ⟨(-427618709079 : ℚ) / 1152921504606846976, (106904677269 : ℚ) / 288230376151711744⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state97, box97⟩

end ABCFlow.Leg3Tangent.Q0

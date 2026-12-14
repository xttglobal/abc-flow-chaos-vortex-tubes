/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-64214593827 : ℚ) / 144115188075855872, (256858373501 : ℚ) / 576460752303423488⟩, ⟨(-31546438345 : ℚ) / 576460752303423488, (15773219171 : ℚ) / 288230376151711744⟩, ⟨(-10870363599 : ℚ) / 288230376151711744, (43481454397 : ℚ) / 1152921504606846976⟩], ![⟨(-2398878207747 : ℚ) / 576460752303423488, (4797756415885 : ℚ) / 1152921504606846976⟩, ⟨(-4347764523 : ℚ) / 9007199254740992, (278256929469 : ℚ) / 576460752303423488⟩, ⟨(-379614461731 : ℚ) / 1152921504606846976, (379614461733 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state94, box94⟩

end ABCFlow.Leg3Tangent.Q2

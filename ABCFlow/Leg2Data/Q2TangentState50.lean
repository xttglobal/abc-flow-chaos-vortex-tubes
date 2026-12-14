/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-50696705 : ℚ) / 144115188075855872, (405574169 : ℚ) / 1152921504606846976⟩, ⟨(-11557679 : ℚ) / 144115188075855872, (92461439 : ℚ) / 1152921504606846976⟩, ⟨(-40100413 : ℚ) / 576460752303423488, (20050207 : ℚ) / 288230376151711744⟩], ![⟨(-17867339415 : ℚ) / 576460752303423488, (35734678805 : ℚ) / 1152921504606846976⟩, ⟨(-2142688465 : ℚ) / 1152921504606846976, (2142688463 : ℚ) / 1152921504606846976⟩, ⟨(-1337623177 : ℚ) / 1152921504606846976, (1337623177 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state50, box50⟩

end ABCFlow.Leg2Tangent.Q2

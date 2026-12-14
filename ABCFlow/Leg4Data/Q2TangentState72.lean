/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-17352054529 : ℚ) / 1152921504606846976, (17352054593 : ℚ) / 1152921504606846976⟩, ⟨(-14211304315 : ℚ) / 576460752303423488, (28422608629 : ℚ) / 1152921504606846976⟩, ⟨(-22935842285 : ℚ) / 1152921504606846976, (11467921143 : ℚ) / 576460752303423488⟩], ![⟨(-106633987329 : ℚ) / 576460752303423488, (53316993705 : ℚ) / 288230376151711744⟩, ⟨(-234732605505 : ℚ) / 1152921504606846976, (234732605511 : ℚ) / 1152921504606846976⟩, ⟨(-23522362755 : ℚ) / 144115188075855872, (188178902037 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state72, box72⟩

end ABCFlow.Leg4Tangent.Q2

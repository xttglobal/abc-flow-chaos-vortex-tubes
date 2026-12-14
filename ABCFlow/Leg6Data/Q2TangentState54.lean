/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-820156779 : ℚ) / 1152921504606846976, (410078373 : ℚ) / 576460752303423488⟩, ⟨(-8601221 : ℚ) / 144115188075855872, (34404881 : ℚ) / 576460752303423488⟩, ⟨(-51299899 : ℚ) / 576460752303423488, (25649947 : ℚ) / 288230376151711744⟩], ![⟨(-194034313 : ℚ) / 9007199254740992, (24836392059 : ℚ) / 1152921504606846976⟩, ⟨(-2073848957 : ℚ) / 1152921504606846976, (518462239 : ℚ) / 288230376151711744⟩, ⟨(-3149030987 : ℚ) / 1152921504606846976, (1574515491 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state54, box54⟩

end ABCFlow.Leg6Tangent.Q2

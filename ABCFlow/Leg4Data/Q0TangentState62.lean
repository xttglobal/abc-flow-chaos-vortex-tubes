/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-6582073205 : ℚ) / 1152921504606846976, (1645517815 : ℚ) / 288230376151711744⟩, ⟨(-216197085 : ℚ) / 72057594037927936, (3459153351 : ℚ) / 1152921504606846976⟩, ⟨(-4039220377 : ℚ) / 1152921504606846976, (2019610191 : ℚ) / 576460752303423488⟩], ![⟨(-210559190261 : ℚ) / 1152921504606846976, (105279594683 : ℚ) / 576460752303423488⟩, ⟨(-8401321601 : ℚ) / 288230376151711744, (16802643201 : ℚ) / 576460752303423488⟩, ⟨(-19300407553 : ℚ) / 576460752303423488, (38600815099 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state62, box62⟩

end ABCFlow.Leg4Tangent.Q0

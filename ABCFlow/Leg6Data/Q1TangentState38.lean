/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-21659253 : ℚ) / 288230376151711744, (86637003 : ℚ) / 1152921504606846976⟩, ⟨(-16741693 : ℚ) / 288230376151711744, (66966759 : ℚ) / 1152921504606846976⟩, ⟨(-44082581 : ℚ) / 1152921504606846976, (22041291 : ℚ) / 576460752303423488⟩], ![⟨(-1216852915 : ℚ) / 576460752303423488, (608426457 : ℚ) / 288230376151711744⟩, ⟨(-1961612277 : ℚ) / 1152921504606846976, (980806161 : ℚ) / 576460752303423488⟩, ⟨(-42437523 : ℚ) / 36028797018963968, (1358000737 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state38, box38⟩

end ABCFlow.Leg6Tangent.Q1

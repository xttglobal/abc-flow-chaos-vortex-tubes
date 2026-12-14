/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State175
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box175 : Fin 2 → JetChecker.Box := ![![⟨(-2205637733167 : ℚ) / 1152921504606846976, (2205637735991 : ℚ) / 1152921504606846976⟩, ⟨(-1967605557539 : ℚ) / 1152921504606846976, (1967605557631 : ℚ) / 1152921504606846976⟩, ⟨(-2304151708065 : ℚ) / 1152921504606846976, (2304151708007 : ℚ) / 1152921504606846976⟩], ![⟨(-15734133870701 : ℚ) / 1152921504606846976, (7867066936201 : ℚ) / 576460752303423488⟩, ⟨(-1260627403535 : ℚ) / 144115188075855872, (5042509614165 : ℚ) / 576460752303423488⟩, ⟨(-5672307971885 : ℚ) / 576460752303423488, (11344615943761 : ℚ) / 1152921504606846976⟩]]

def state175 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state175, box175⟩

end ABCFlow.Leg6Tangent.Q2

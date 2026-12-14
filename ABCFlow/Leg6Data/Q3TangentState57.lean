/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1277362245 : ℚ) / 1152921504606846976, (1277362131 : ℚ) / 1152921504606846976⟩, ⟨(-35486809 : ℚ) / 576460752303423488, (70973617 : ℚ) / 1152921504606846976⟩, ⟨(-36491079 : ℚ) / 576460752303423488, (36491077 : ℚ) / 576460752303423488⟩], ![⟨(-4822731105 : ℚ) / 144115188075855872, (38581848869 : ℚ) / 1152921504606846976⟩, ⟨(-2061300979 : ℚ) / 1152921504606846976, (515325245 : ℚ) / 288230376151711744⟩, ⟨(-2162947575 : ℚ) / 1152921504606846976, (1081473789 : ℚ) / 576460752303423488⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state57, box57⟩

end ABCFlow.Leg6Tangent.Q3

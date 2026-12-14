/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-2428354677 : ℚ) / 1152921504606846976, (151772157 : ℚ) / 72057594037927936⟩, ⟨(-648541003 : ℚ) / 1152921504606846976, (324270503 : ℚ) / 576460752303423488⟩, ⟨(-677404911 : ℚ) / 1152921504606846976, (338702455 : ℚ) / 576460752303423488⟩], ![⟨(-32481155557 : ℚ) / 576460752303423488, (64962311161 : ℚ) / 1152921504606846976⟩, ⟨(-10441983785 : ℚ) / 1152921504606846976, (10441983785 : ℚ) / 1152921504606846976⟩, ⟨(-10941605619 : ℚ) / 1152921504606846976, (5470802809 : ℚ) / 576460752303423488⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state72, box72⟩

end ABCFlow.Leg6Tangent.Q3

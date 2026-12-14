/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-16150710105 : ℚ) / 1152921504606846976, (16150711025 : ℚ) / 1152921504606846976⟩, ⟨(-25545757449 : ℚ) / 1152921504606846976, (25545757449 : ℚ) / 1152921504606846976⟩, ⟨(-10048926155 : ℚ) / 576460752303423488, (10048926157 : ℚ) / 576460752303423488⟩], ![⟨(-96706400829 : ℚ) / 576460752303423488, (193412801615 : ℚ) / 1152921504606846976⟩, ⟨(-108334064957 : ℚ) / 576460752303423488, (216668129915 : ℚ) / 1152921504606846976⟩, ⟨(-10583067833 : ℚ) / 72057594037927936, (169329085325 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state71, box71⟩

end ABCFlow.Leg2Tangent.Q2

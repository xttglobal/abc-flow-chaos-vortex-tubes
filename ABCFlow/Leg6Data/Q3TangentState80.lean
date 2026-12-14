/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-3644564327 : ℚ) / 1152921504606846976, (1822282113 : ℚ) / 576460752303423488⟩, ⟨(-1935841125 : ℚ) / 1152921504606846976, (1935841129 : ℚ) / 1152921504606846976⟩, ⟨(-349843533 : ℚ) / 288230376151711744, (349843533 : ℚ) / 288230376151711744⟩], ![⟨(-36690194771 : ℚ) / 576460752303423488, (73380389571 : ℚ) / 1152921504606846976⟩, ⟨(-30870522033 : ℚ) / 1152921504606846976, (15435261015 : ℚ) / 576460752303423488⟩, ⟨(-11167624849 : ℚ) / 576460752303423488, (22335249701 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state80, box80⟩

end ABCFlow.Leg6Tangent.Q3

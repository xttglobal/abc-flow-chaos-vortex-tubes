/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State145
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box145 : Fin 2 → JetChecker.Box := ![![⟨(-1227842749061 : ℚ) / 1152921504606846976, (613921373865 : ℚ) / 576460752303423488⟩, ⟨(-270819929497 : ℚ) / 1152921504606846976, (270819929497 : ℚ) / 1152921504606846976⟩, ⟨(-91851389747 : ℚ) / 576460752303423488, (183702779501 : ℚ) / 1152921504606846976⟩], ![⟨(-13168830150061 : ℚ) / 1152921504606846976, (13168830149771 : ℚ) / 1152921504606846976⟩, ⟨(-896686980461 : ℚ) / 576460752303423488, (1793373960899 : ℚ) / 1152921504606846976⟩, ⟨(-144420387929 : ℚ) / 144115188075855872, (577681551713 : ℚ) / 576460752303423488⟩]]

def state145 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state145, box145⟩

end ABCFlow.Leg6Tangent.Q3

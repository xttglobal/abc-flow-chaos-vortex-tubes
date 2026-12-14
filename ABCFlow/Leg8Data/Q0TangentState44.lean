/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-1928679 : ℚ) / 18014398509481984, (61717693 : ℚ) / 576460752303423488⟩, ⟨(-13379775 : ℚ) / 576460752303423488, (26759545 : ℚ) / 1152921504606846976⟩, ⟨(-9613643 : ℚ) / 576460752303423488, (9613643 : ℚ) / 576460752303423488⟩], ![⟨(-13060010591 : ℚ) / 1152921504606846976, (13060010983 : ℚ) / 1152921504606846976⟩, ⟨(-1360120657 : ℚ) / 1152921504606846976, (340030169 : ℚ) / 288230376151711744⟩, ⟨(-580696765 : ℚ) / 1152921504606846976, (290348383 : ℚ) / 576460752303423488⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state44, box44⟩

end ABCFlow.Leg8Tangent.Q0

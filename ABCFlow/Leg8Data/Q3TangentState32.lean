/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-7817403 : ℚ) / 1152921504606846976, (3908703 : ℚ) / 576460752303423488⟩, ⟨(-4658965 : ℚ) / 1152921504606846976, (2329489 : ℚ) / 576460752303423488⟩, ⟨(-333323 : ℚ) / 288230376151711744, (1333293 : ℚ) / 1152921504606846976⟩], ![⟨(-692001009 : ℚ) / 576460752303423488, (346000507 : ℚ) / 288230376151711744⟩, ⟨(-23548555 : ℚ) / 36028797018963968, (376776885 : ℚ) / 576460752303423488⟩, ⟨(-153209543 : ℚ) / 1152921504606846976, (153209543 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state32, box32⟩

end ABCFlow.Leg8Tangent.Q3

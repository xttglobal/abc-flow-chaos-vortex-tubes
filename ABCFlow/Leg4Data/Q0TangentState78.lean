/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-54352198339 : ℚ) / 1152921504606846976, (54352197745 : ℚ) / 1152921504606846976⟩, ⟨(-36882299747 : ℚ) / 1152921504606846976, (36882299733 : ℚ) / 1152921504606846976⟩, ⟨(-46833545527 : ℚ) / 1152921504606846976, (46833545535 : ℚ) / 1152921504606846976⟩], ![⟨(-489781132237 : ℚ) / 1152921504606846976, (122445282989 : ℚ) / 288230376151711744⟩, ⟨(-302128232839 : ℚ) / 1152921504606846976, (302128232835 : ℚ) / 1152921504606846976⟩, ⟨(-95441167225 : ℚ) / 288230376151711744, (381764668873 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state78, box78⟩

end ABCFlow.Leg4Tangent.Q0

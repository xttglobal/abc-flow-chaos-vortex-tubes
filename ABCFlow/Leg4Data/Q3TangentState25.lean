/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-43099 : ℚ) / 36028797018963968, (689583 : ℚ) / 576460752303423488⟩, ⟨(-545087 : ℚ) / 576460752303423488, (1090145 : ℚ) / 1152921504606846976⟩, ⟨(-52775 : ℚ) / 288230376151711744, (211099 : ℚ) / 1152921504606846976⟩], ![⟨(-375704583 : ℚ) / 1152921504606846976, (375704593 : ℚ) / 1152921504606846976⟩, ⟨(-295754077 : ℚ) / 1152921504606846976, (295754083 : ℚ) / 1152921504606846976⟩, ⟨(-51056625 : ℚ) / 1152921504606846976, (25528313 : ℚ) / 576460752303423488⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state25, box25⟩

end ABCFlow.Leg4Tangent.Q3

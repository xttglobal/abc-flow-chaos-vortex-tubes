/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-124702955831 : ℚ) / 288230376151711744, (249405914113 : ℚ) / 576460752303423488⟩, ⟨(-12187661749 : ℚ) / 576460752303423488, (6093830937 : ℚ) / 288230376151711744⟩, ⟨(-3739330137 : ℚ) / 1152921504606846976, (1869665069 : ℚ) / 576460752303423488⟩], ![⟨(-8058915263663 : ℚ) / 1152921504606846976, (8058915266587 : ℚ) / 1152921504606846976⟩, ⟨(-174395283593 : ℚ) / 576460752303423488, (174395283661 : ℚ) / 576460752303423488⟩, ⟨(-26417941071 : ℚ) / 1152921504606846976, (26417941071 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state117, box117⟩

end ABCFlow.Leg6Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-19466947 : ℚ) / 576460752303423488, (19467019 : ℚ) / 576460752303423488⟩, ⟨(-5269641 : ℚ) / 576460752303423488, (10539309 : ℚ) / 1152921504606846976⟩, ⟨(-1436721 : ℚ) / 288230376151711744, (5746885 : ℚ) / 1152921504606846976⟩], ![⟨(-3238450169 : ℚ) / 576460752303423488, (6476900151 : ℚ) / 1152921504606846976⟩, ⟨(-572828823 : ℚ) / 576460752303423488, (1145657619 : ℚ) / 1152921504606846976⟩, ⟨(-366375115 : ℚ) / 1152921504606846976, (366375115 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state40, box40⟩

end ABCFlow.Leg4Tangent.Q1

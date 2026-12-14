/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-9494278325 : ℚ) / 1152921504606846976, (2373569427 : ℚ) / 288230376151711744⟩, ⟨(-7958574491 : ℚ) / 1152921504606846976, (3979287243 : ℚ) / 576460752303423488⟩, ⟨(-7527658513 : ℚ) / 1152921504606846976, (7527658515 : ℚ) / 1152921504606846976⟩], ![⟨(-100897771177 : ℚ) / 576460752303423488, (201795542797 : ℚ) / 1152921504606846976⟩, ⟨(-70971575845 : ℚ) / 1152921504606846976, (2217861745 : ℚ) / 36028797018963968⟩, ⟨(-33359524265 : ℚ) / 576460752303423488, (33359524265 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state64, box64⟩

end ABCFlow.Leg2Tangent.Q0

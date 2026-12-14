/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State182
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box182 : Fin 2 → JetChecker.Box := ![![⟨(-5016264475533 : ℚ) / 576460752303423488, (10032528954589 : ℚ) / 1152921504606846976⟩, ⟨(-2918157279191 : ℚ) / 1152921504606846976, (364769659911 : ℚ) / 144115188075855872⟩, ⟨(-1996255417109 : ℚ) / 1152921504606846976, (499063854265 : ℚ) / 288230376151711744⟩], ![⟨(-13887467824849 : ℚ) / 288230376151711744, (13887467825365 : ℚ) / 288230376151711744⟩, ⟨(-14604389455541 : ℚ) / 1152921504606846976, (3651097363895 : ℚ) / 288230376151711744⟩, ⟨(-306834192755 : ℚ) / 36028797018963968, (9818694168151 : ℚ) / 1152921504606846976⟩]]

def state182 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state182, box182⟩

end ABCFlow.Leg6Tangent.Q2

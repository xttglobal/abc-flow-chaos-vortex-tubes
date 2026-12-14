/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State169
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box169 : Fin 2 → JetChecker.Box := ![![⟨(-1838293954641 : ℚ) / 1152921504606846976, (1838293959429 : ℚ) / 1152921504606846976⟩, ⟨(-1165594916855 : ℚ) / 1152921504606846976, (1165594916933 : ℚ) / 1152921504606846976⟩, ⟨(-760853034859 : ℚ) / 1152921504606846976, (760853034841 : ℚ) / 1152921504606846976⟩], ![⟨(-17224246447193 : ℚ) / 1152921504606846976, (17224246450091 : ℚ) / 1152921504606846976⟩, ⟨(-3100549444919 : ℚ) / 576460752303423488, (6201098889891 : ℚ) / 1152921504606846976⟩, ⟨(-1876709963891 : ℚ) / 576460752303423488, (938354981945 : ℚ) / 288230376151711744⟩]]

def state169 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state169, box169⟩

end ABCFlow.Leg6Tangent.Q2

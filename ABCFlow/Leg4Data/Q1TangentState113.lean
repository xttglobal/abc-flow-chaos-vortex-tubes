/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-387344427389 : ℚ) / 1152921504606846976, (48418053635 : ℚ) / 144115188075855872⟩, ⟨(-111549758015 : ℚ) / 288230376151711744, (446199032067 : ℚ) / 1152921504606846976⟩, ⟨(-96142892479 : ℚ) / 288230376151711744, (384571569925 : ℚ) / 1152921504606846976⟩], ![⟨(-2966815161311 : ℚ) / 1152921504606846976, (2966815159175 : ℚ) / 1152921504606846976⟩, ⟨(-3041229407143 : ℚ) / 1152921504606846976, (1520614703567 : ℚ) / 576460752303423488⟩, ⟨(-2526042050497 : ℚ) / 1152921504606846976, (631510512625 : ℚ) / 288230376151711744⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state113, box113⟩

end ABCFlow.Leg4Tangent.Q1

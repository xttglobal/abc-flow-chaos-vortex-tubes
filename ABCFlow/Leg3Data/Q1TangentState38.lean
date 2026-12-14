/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-13329703 : ℚ) / 576460752303423488, (26659469 : ℚ) / 1152921504606846976⟩, ⟨(-133871 : ℚ) / 18014398509481984, (2141935 : ℚ) / 288230376151711744⟩, ⟨(-4004931 : ℚ) / 1152921504606846976, (1001233 : ℚ) / 288230376151711744⟩], ![⟨(-4554452937 : ℚ) / 1152921504606846976, (4554452997 : ℚ) / 1152921504606846976⟩, ⟨(-1074523151 : ℚ) / 1152921504606846976, (537261579 : ℚ) / 576460752303423488⟩, ⟨(-152158971 : ℚ) / 576460752303423488, (304317941 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state38, box38⟩

end ABCFlow.Leg3Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-82427951 : ℚ) / 576460752303423488, (41213975 : ℚ) / 288230376151711744⟩, ⟨(-16909859 : ℚ) / 576460752303423488, (4227465 : ℚ) / 144115188075855872⟩, ⟨(-13332527 : ℚ) / 576460752303423488, (6666263 : ℚ) / 288230376151711744⟩], ![⟨(-18177473583 : ℚ) / 1152921504606846976, (4544368341 : ℚ) / 288230376151711744⟩, ⟨(-366777641 : ℚ) / 288230376151711744, (1467110555 : ℚ) / 1152921504606846976⟩, ⟨(-177444083 : ℚ) / 288230376151711744, (709776331 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state46, box46⟩

end ABCFlow.Leg2Tangent.Q3

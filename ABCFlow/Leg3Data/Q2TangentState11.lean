/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-70387 : ℚ) / 576460752303423488, (140775 : ℚ) / 1152921504606846976⟩, ⟨(-55645 : ℚ) / 576460752303423488, (13911 : ℚ) / 144115188075855872⟩, ⟨(-40121 : ℚ) / 576460752303423488, (5015 : ℚ) / 72057594037927936⟩], ![⟨(-38065059 : ℚ) / 1152921504606846976, (9516265 : ℚ) / 288230376151711744⟩, ⟨(-30213357 : ℚ) / 1152921504606846976, (30213353 : ℚ) / 1152921504606846976⟩, ⟨(-10925559 : ℚ) / 576460752303423488, (10925559 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state11, box11⟩

end ABCFlow.Leg3Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-88390939 : ℚ) / 576460752303423488, (88391159 : ℚ) / 576460752303423488⟩, ⟨(-34970489 : ℚ) / 1152921504606846976, (8742627 : ℚ) / 288230376151711744⟩, ⟨(-28687315 : ℚ) / 1152921504606846976, (7171829 : ℚ) / 288230376151711744⟩], ![⟨(-10668807777 : ℚ) / 576460752303423488, (10668807495 : ℚ) / 576460752303423488⟩, ⟨(-746192965 : ℚ) / 576460752303423488, (186548239 : ℚ) / 144115188075855872⟩, ⟨(-189322917 : ℚ) / 288230376151711744, (189322917 : ℚ) / 288230376151711744⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state47, box47⟩

end ABCFlow.Leg4Tangent.Q1

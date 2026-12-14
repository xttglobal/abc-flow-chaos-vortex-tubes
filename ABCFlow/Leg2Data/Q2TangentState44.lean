/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-53314729 : ℚ) / 576460752303423488, (53314831 : ℚ) / 576460752303423488⟩, ⟨(-22806647 : ℚ) / 1152921504606846976, (22806657 : ℚ) / 1152921504606846976⟩, ⟨(-8202523 : ℚ) / 576460752303423488, (16405047 : ℚ) / 1152921504606846976⟩], ![⟨(-12948920823 : ℚ) / 1152921504606846976, (12948920811 : ℚ) / 1152921504606846976⟩, ⟨(-1320554101 : ℚ) / 1152921504606846976, (82534631 : ℚ) / 72057594037927936⟩, ⟨(-140210065 : ℚ) / 288230376151711744, (140210065 : ℚ) / 288230376151711744⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state44, box44⟩

end ABCFlow.Leg2Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-140761 : ℚ) / 1152921504606846976, (140763 : ℚ) / 1152921504606846976⟩, ⟨(-111291 : ℚ) / 1152921504606846976, (13911 : ℚ) / 144115188075855872⟩, ⟨(-40119 : ℚ) / 576460752303423488, (80239 : ℚ) / 1152921504606846976⟩], ![⟨(-38066139 : ℚ) / 1152921504606846976, (4758267 : ℚ) / 144115188075855872⟩, ⟨(-7554439 : ℚ) / 288230376151711744, (7554439 : ℚ) / 288230376151711744⟩, ⟨(-2731567 : ℚ) / 144115188075855872, (5463135 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state11, box11⟩

end ABCFlow.Leg3Tangent.Q0

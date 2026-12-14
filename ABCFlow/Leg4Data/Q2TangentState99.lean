/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-794065262867 : ℚ) / 1152921504606846976, (794065263143 : ℚ) / 1152921504606846976⟩, ⟨(-11809798855 : ℚ) / 144115188075855872, (47239195419 : ℚ) / 576460752303423488⟩, ⟨(-69484495831 : ℚ) / 1152921504606846976, (8685561979 : ℚ) / 144115188075855872⟩], ![⟨(-6734261539931 : ℚ) / 1152921504606846976, (1683565385141 : ℚ) / 288230376151711744⟩, ⟨(-364716017811 : ℚ) / 576460752303423488, (45589502227 : ℚ) / 72057594037927936⟩, ⟨(-32693880827 : ℚ) / 72057594037927936, (523102093225 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state99, box99⟩

end ABCFlow.Leg4Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State136
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box136 : Fin 2 → JetChecker.Box := ![![⟨(-417809426303 : ℚ) / 1152921504606846976, (104452357029 : ℚ) / 288230376151711744⟩, ⟨(-147592857519 : ℚ) / 1152921504606846976, (9224553609 : ℚ) / 72057594037927936⟩, ⟨(-127356122573 : ℚ) / 1152921504606846976, (127356122581 : ℚ) / 1152921504606846976⟩], ![⟨(-2660076750413 : ℚ) / 576460752303423488, (5320153500523 : ℚ) / 1152921504606846976⟩, ⟨(-570167308933 : ℚ) / 576460752303423488, (1140334617863 : ℚ) / 1152921504606846976⟩, ⟨(-799065832831 : ℚ) / 1152921504606846976, (799065832829 : ℚ) / 1152921504606846976⟩]]

def state136 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state136, box136⟩

end ABCFlow.Leg6Tangent.Q0

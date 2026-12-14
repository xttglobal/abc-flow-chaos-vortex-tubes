/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-725515 : ℚ) / 576460752303423488, (1451031 : ℚ) / 1152921504606846976⟩, ⟨(-1683273 : ℚ) / 1152921504606846976, (420817 : ℚ) / 288230376151711744⟩, ⟨(-495241 : ℚ) / 1152921504606846976, (495241 : ℚ) / 1152921504606846976⟩], ![⟨(-16687779 : ℚ) / 1152921504606846976, (16687785 : ℚ) / 1152921504606846976⟩, ⟨(-19106287 : ℚ) / 1152921504606846976, (4776571 : ℚ) / 288230376151711744⟩, ⟨(-6318455 : ℚ) / 1152921504606846976, (6318455 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state19, box19⟩

end ABCFlow.Leg6Tangent.Q2

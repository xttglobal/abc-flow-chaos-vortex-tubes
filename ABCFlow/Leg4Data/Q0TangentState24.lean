/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1136393 : ℚ) / 1152921504606846976, (1136393 : ℚ) / 1152921504606846976⟩, ⟨(-910787 : ℚ) / 1152921504606846976, (910775 : ℚ) / 1152921504606846976⟩, ⟨(-86795 : ℚ) / 576460752303423488, (43397 : ℚ) / 288230376151711744⟩], ![⟨(-78267005 : ℚ) / 288230376151711744, (156534009 : ℚ) / 576460752303423488⟩, ⟨(-15661429 : ℚ) / 72057594037927936, (62645715 : ℚ) / 288230376151711744⟩, ⟨(-2721211 : ℚ) / 72057594037927936, (2721211 : ℚ) / 72057594037927936⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state24, box24⟩

end ABCFlow.Leg4Tangent.Q0

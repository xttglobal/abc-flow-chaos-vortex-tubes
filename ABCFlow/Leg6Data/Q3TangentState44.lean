/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-91233581 : ℚ) / 576460752303423488, (45616787 : ℚ) / 288230376151711744⟩, ⟨(-62630845 : ℚ) / 1152921504606846976, (15657715 : ℚ) / 288230376151711744⟩, ⟨(-48842017 : ℚ) / 576460752303423488, (48842013 : ℚ) / 576460752303423488⟩], ![⟨(-5403034395 : ℚ) / 1152921504606846976, (5403034399 : ℚ) / 1152921504606846976⟩, ⟨(-939452767 : ℚ) / 576460752303423488, (1878905535 : ℚ) / 1152921504606846976⟩, ⟨(-3030805301 : ℚ) / 1152921504606846976, (3030805305 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state44, box44⟩

end ABCFlow.Leg6Tangent.Q3

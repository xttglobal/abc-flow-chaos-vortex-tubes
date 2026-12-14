/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-2002048663 : ℚ) / 576460752303423488, (2002048613 : ℚ) / 576460752303423488⟩, ⟨(-144766799 : ℚ) / 72057594037927936, (579067197 : ℚ) / 288230376151711744⟩, ⟨(-2923281 : ℚ) / 2251799813685248, (1496719873 : ℚ) / 1152921504606846976⟩], ![⟨(-78813985893 : ℚ) / 1152921504606846976, (39406992961 : ℚ) / 576460752303423488⟩, ⟨(-9237088013 : ℚ) / 288230376151711744, (36948352049 : ℚ) / 1152921504606846976⟩, ⟨(-11947561149 : ℚ) / 576460752303423488, (23895122301 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state81, box81⟩

end ABCFlow.Leg6Tangent.Q3

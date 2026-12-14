/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-30619 : ℚ) / 576460752303423488, (61239 : ℚ) / 1152921504606846976⟩, ⟨(-30533 : ℚ) / 576460752303423488, (61065 : ℚ) / 1152921504606846976⟩, ⟨(-43985 : ℚ) / 1152921504606846976, (21993 : ℚ) / 576460752303423488⟩], ![⟨(-16382717 : ℚ) / 1152921504606846976, (16382715 : ℚ) / 1152921504606846976⟩, ⟨(-4106155 : ℚ) / 288230376151711744, (16424619 : ℚ) / 1152921504606846976⟩, ⟨(-1481681 : ℚ) / 144115188075855872, (2963363 : ℚ) / 288230376151711744⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state8, box8⟩

end ABCFlow.Leg3Tangent.Q0

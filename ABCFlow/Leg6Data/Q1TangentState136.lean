/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State136
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box136 : Fin 2 → JetChecker.Box := ![![⟨(-418980443447 : ℚ) / 1152921504606846976, (209490222557 : ℚ) / 576460752303423488⟩, ⟨(-18511445881 : ℚ) / 144115188075855872, (9255722953 : ℚ) / 72057594037927936⟩, ⟨(-127571063635 : ℚ) / 1152921504606846976, (15946382955 : ℚ) / 144115188075855872⟩], ![⟨(-1334652404379 : ℚ) / 288230376151711744, (5338609615815 : ℚ) / 1152921504606846976⟩, ⟨(-286390018751 : ℚ) / 288230376151711744, (572780037437 : ℚ) / 576460752303423488⟩, ⟨(-200364137835 : ℚ) / 288230376151711744, (801456551335 : ℚ) / 1152921504606846976⟩]]

def state136 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state136, box136⟩

end ABCFlow.Leg6Tangent.Q1

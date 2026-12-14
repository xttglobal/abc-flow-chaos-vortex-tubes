/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-23310127 : ℚ) / 9007199254740992, (745924037 : ℚ) / 288230376151711744⟩, ⟨(-95211631 : ℚ) / 288230376151711744, (380846521 : ℚ) / 1152921504606846976⟩, ⟨(-447649903 : ℚ) / 1152921504606846976, (447649889 : ℚ) / 1152921504606846976⟩], ![⟨(-84713228657 : ℚ) / 1152921504606846976, (84713228639 : ℚ) / 1152921504606846976⟩, ⟨(-6465246155 : ℚ) / 1152921504606846976, (808155769 : ℚ) / 144115188075855872⟩, ⟨(-3806111817 : ℚ) / 576460752303423488, (1903055907 : ℚ) / 288230376151711744⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state68, box68⟩

end ABCFlow.Leg6Tangent.Q2

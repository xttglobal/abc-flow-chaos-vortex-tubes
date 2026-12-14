/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-53763968643 : ℚ) / 1152921504606846976, (13440992115 : ℚ) / 288230376151711744⟩, ⟨(-1864434441 : ℚ) / 72057594037927936, (3728868881 : ℚ) / 144115188075855872⟩, ⟨(-42948786833 : ℚ) / 1152921504606846976, (42948786845 : ℚ) / 1152921504606846976⟩], ![⟨(-260315735967 : ℚ) / 576460752303423488, (130157868141 : ℚ) / 288230376151711744⟩, ⟨(-267682704267 : ℚ) / 1152921504606846976, (267682704279 : ℚ) / 1152921504606846976⟩, ⟨(-383850707387 : ℚ) / 1152921504606846976, (383850707389 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state78, box78⟩

end ABCFlow.Leg3Tangent.Q0

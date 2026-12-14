/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-4952039 : ℚ) / 1152921504606846976, (309503 : ℚ) / 72057594037927936⟩, ⟨(-804989 : ℚ) / 288230376151711744, (1609983 : ℚ) / 576460752303423488⟩, ⟨(-856025 : ℚ) / 1152921504606846976, (856025 : ℚ) / 1152921504606846976⟩], ![⟨(-139119527 : ℚ) / 144115188075855872, (278239049 : ℚ) / 288230376151711744⟩, ⟨(-337035199 : ℚ) / 576460752303423488, (21064699 : ℚ) / 36028797018963968⟩, ⟨(-130947749 : ℚ) / 1152921504606846976, (130947749 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state31, box31⟩

end ABCFlow.Leg3Tangent.Q3

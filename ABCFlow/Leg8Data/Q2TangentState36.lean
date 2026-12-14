/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-5216791 : ℚ) / 288230376151711744, (20867121 : ℚ) / 1152921504606846976⟩, ⟨(-8202679 : ℚ) / 1152921504606846976, (4101331 : ℚ) / 576460752303423488⟩, ⟨(-811561 : ℚ) / 288230376151711744, (811561 : ℚ) / 288230376151711744⟩], ![⟨(-3160244243 : ℚ) / 1152921504606846976, (395030529 : ℚ) / 144115188075855872⟩, ⟨(-1004030699 : ℚ) / 1152921504606846976, (251007669 : ℚ) / 288230376151711744⟩, ⟨(-31572795 : ℚ) / 144115188075855872, (252582361 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state36, box36⟩

end ABCFlow.Leg8Tangent.Q2

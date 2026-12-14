/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-131731 : ℚ) / 288230376151711744, (526933 : ℚ) / 1152921504606846976⟩, ⟨(-405445 : ℚ) / 1152921504606846976, (50679 : ℚ) / 144115188075855872⟩, ⟨(-109035 : ℚ) / 1152921504606846976, (54517 : ℚ) / 576460752303423488⟩], ![⟨(-14941901 : ℚ) / 144115188075855872, (59767601 : ℚ) / 576460752303423488⟩, ⟨(-5750623 : ℚ) / 72057594037927936, (92009973 : ℚ) / 1152921504606846976⟩, ⟨(-12191005 : ℚ) / 576460752303423488, (24382011 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state18, box18⟩

end ABCFlow.Leg7Tangent.Q0

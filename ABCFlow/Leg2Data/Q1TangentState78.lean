/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-7523361003 : ℚ) / 144115188075855872, (3761680477 : ℚ) / 72057594037927936⟩, ⟨(-32922042423 : ℚ) / 1152921504606846976, (16461021207 : ℚ) / 576460752303423488⟩, ⟨(-11934111511 : ℚ) / 288230376151711744, (23868223025 : ℚ) / 576460752303423488⟩], ![⟨(-272339745185 : ℚ) / 576460752303423488, (136169872523 : ℚ) / 288230376151711744⟩, ⟨(-277190870423 : ℚ) / 1152921504606846976, (277190870415 : ℚ) / 1152921504606846976⟩, ⟨(-400384423955 : ℚ) / 1152921504606846976, (200192211981 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state78, box78⟩

end ABCFlow.Leg2Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-36573 : ℚ) / 1152921504606846976, (36575 : ℚ) / 1152921504606846976⟩, ⟨(-3557 : ℚ) / 144115188075855872, (28455 : ℚ) / 1152921504606846976⟩, ⟨(-1873 : ℚ) / 72057594037927936, (29967 : ℚ) / 1152921504606846976⟩], ![⟨(-2398931 : ℚ) / 288230376151711744, (9595723 : ℚ) / 1152921504606846976⟩, ⟨(-3753259 : ℚ) / 576460752303423488, (1876629 : ℚ) / 288230376151711744⟩, ⟨(-7913021 : ℚ) / 1152921504606846976, (7913021 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state5, box5⟩

end ABCFlow.Leg3Tangent.Q2

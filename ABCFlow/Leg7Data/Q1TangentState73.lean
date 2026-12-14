/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-7473399251 : ℚ) / 288230376151711744, (7473398713 : ℚ) / 288230376151711744⟩, ⟨(-11339508169 : ℚ) / 288230376151711744, (5669754081 : ℚ) / 144115188075855872⟩, ⟨(-34911541549 : ℚ) / 1152921504606846976, (17455770773 : ℚ) / 576460752303423488⟩], ![⟨(-36876025923 : ℚ) / 144115188075855872, (295008207607 : ℚ) / 1152921504606846976⟩, ⟨(-43634431281 : ℚ) / 144115188075855872, (349075450255 : ℚ) / 1152921504606846976⟩, ⟨(-66744773559 : ℚ) / 288230376151711744, (8343096695 : ℚ) / 36028797018963968⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state73, box73⟩

end ABCFlow.Leg7Tangent.Q1

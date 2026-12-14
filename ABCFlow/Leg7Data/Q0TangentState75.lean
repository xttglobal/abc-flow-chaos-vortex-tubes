/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-11175928681 : ℚ) / 288230376151711744, (5587964205 : ℚ) / 144115188075855872⟩, ⟨(-51521624071 : ℚ) / 1152921504606846976, (51521624047 : ℚ) / 1152921504606846976⟩, ⟨(-42910437029 : ℚ) / 1152921504606846976, (42910437027 : ℚ) / 1152921504606846976⟩], ![⟨(-396993362943 : ℚ) / 1152921504606846976, (396993362991 : ℚ) / 1152921504606846976⟩, ⟨(-98825926163 : ℚ) / 288230376151711744, (395303704661 : ℚ) / 1152921504606846976⟩, ⟨(-163638692253 : ℚ) / 576460752303423488, (5113709133 : ℚ) / 18014398509481984⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state75, box75⟩

end ABCFlow.Leg7Tangent.Q0

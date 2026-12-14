/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-236930565 : ℚ) / 1152921504606846976, (236930855 : ℚ) / 1152921504606846976⟩, ⟨(-12276013 : ℚ) / 288230376151711744, (49104051 : ℚ) / 1152921504606846976⟩, ⟨(-5131405 : ℚ) / 144115188075855872, (41051241 : ℚ) / 1152921504606846976⟩], ![⟨(-396695207 : ℚ) / 18014398509481984, (3173561693 : ℚ) / 144115188075855872⟩, ⟨(-840961419 : ℚ) / 576460752303423488, (1681922845 : ℚ) / 1152921504606846976⟩, ⟨(-917408993 : ℚ) / 1152921504606846976, (917408993 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state48, box48⟩

end ABCFlow.Leg3Tangent.Q1

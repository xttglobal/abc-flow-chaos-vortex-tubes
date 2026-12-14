/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-170967913313 : ℚ) / 1152921504606846976, (21370989233 : ℚ) / 144115188075855872⟩, ⟨(-465572287 : ℚ) / 9007199254740992, (14898313187 : ℚ) / 288230376151711744⟩, ⟨(-49115197455 : ℚ) / 1152921504606846976, (49115197443 : ℚ) / 1152921504606846976⟩], ![⟨(-201512612129 : ℚ) / 144115188075855872, (1612100895633 : ℚ) / 1152921504606846976⟩, ⟨(-66786504885 : ℚ) / 144115188075855872, (534292039093 : ℚ) / 1152921504606846976⟩, ⟨(-439883049131 : ℚ) / 1152921504606846976, (109970762277 : ℚ) / 288230376151711744⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state85, box85⟩

end ABCFlow.Leg3Tangent.Q3

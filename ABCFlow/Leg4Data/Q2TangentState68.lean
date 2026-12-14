/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-6579951321 : ℚ) / 576460752303423488, (13159902743 : ℚ) / 1152921504606846976⟩, ⟨(-3741177857 : ℚ) / 288230376151711744, (14964711427 : ℚ) / 1152921504606846976⟩, ⟨(-13683366525 : ℚ) / 1152921504606846976, (13683366525 : ℚ) / 1152921504606846976⟩], ![⟨(-224269138307 : ℚ) / 1152921504606846976, (112134569283 : ℚ) / 576460752303423488⟩, ⟨(-125612187235 : ℚ) / 1152921504606846976, (31403046809 : ℚ) / 288230376151711744⟩, ⟨(-14281779367 : ℚ) / 144115188075855872, (114254234935 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state68, box68⟩

end ABCFlow.Leg4Tangent.Q2

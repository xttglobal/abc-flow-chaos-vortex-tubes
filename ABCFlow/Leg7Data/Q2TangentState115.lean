/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-198570444239 : ℚ) / 288230376151711744, (794281778347 : ℚ) / 1152921504606846976⟩, ⟨(-230298781491 : ℚ) / 288230376151711744, (115149390745 : ℚ) / 144115188075855872⟩, ⟨(-325600583499 : ℚ) / 576460752303423488, (325600583497 : ℚ) / 576460752303423488⟩], ![⟨(-5369120302991 : ℚ) / 1152921504606846976, (5369120304451 : ℚ) / 1152921504606846976⟩, ⟨(-5842298357295 : ℚ) / 1152921504606846976, (2921149178655 : ℚ) / 576460752303423488⟩, ⟨(-4034311143203 : ℚ) / 1152921504606846976, (4034311143263 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state115, box115⟩

end ABCFlow.Leg7Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State183
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box183 : Fin 2 → JetChecker.Box := ![![⟨(-5834045351065 : ℚ) / 576460752303423488, (11668090706025 : ℚ) / 1152921504606846976⟩, ⟨(-725665160085 : ℚ) / 288230376151711744, (2902660640435 : ℚ) / 1152921504606846976⟩, ⟨(-1999434838001 : ℚ) / 1152921504606846976, (31241169343 : ℚ) / 18014398509481984⟩], ![⟨(-64252722821491 : ℚ) / 1152921504606846976, (8031590352971 : ℚ) / 144115188075855872⟩, ⟨(-7257316270903 : ℚ) / 576460752303423488, (14514632541843 : ℚ) / 1152921504606846976⟩, ⟨(-9831534163729 : ℚ) / 1152921504606846976, (1228941770465 : ℚ) / 144115188075855872⟩]]

def state183 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state183, box183⟩

end ABCFlow.Leg6Tangent.Q2

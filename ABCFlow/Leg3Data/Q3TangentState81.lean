/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-44666816149 : ℚ) / 576460752303423488, (89333632639 : ℚ) / 1152921504606846976⟩, ⟨(-19471866313 : ℚ) / 576460752303423488, (4867966579 : ℚ) / 144115188075855872⟩, ⟨(-27111684499 : ℚ) / 576460752303423488, (27111684493 : ℚ) / 576460752303423488⟩], ![⟨(-849958439223 : ℚ) / 1152921504606846976, (424979219185 : ℚ) / 576460752303423488⟩, ⟨(-87474423605 : ℚ) / 288230376151711744, (349897694421 : ℚ) / 1152921504606846976⟩, ⟨(-243098726943 : ℚ) / 576460752303423488, (486197453863 : ℚ) / 1152921504606846976⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state81, box81⟩

end ABCFlow.Leg3Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-13070219699 : ℚ) / 1152921504606846976, (6535110435 : ℚ) / 576460752303423488⟩, ⟨(-19025369207 : ℚ) / 1152921504606846976, (2378171151 : ℚ) / 144115188075855872⟩, ⟨(-16234900753 : ℚ) / 1152921504606846976, (16234900757 : ℚ) / 1152921504606846976⟩], ![⟨(-91725617583 : ℚ) / 576460752303423488, (22931404389 : ℚ) / 144115188075855872⟩, ⟨(-40514275445 : ℚ) / 288230376151711744, (40514275445 : ℚ) / 288230376151711744⟩, ⟨(-17173068037 : ℚ) / 144115188075855872, (68692272147 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state69, box69⟩

end ABCFlow.Leg2Tangent.Q2

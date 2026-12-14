/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-405745393 : ℚ) / 1152921504606846976, (202872695 : ℚ) / 576460752303423488⟩, ⟨(-92487843 : ℚ) / 1152921504606846976, (92487847 : ℚ) / 1152921504606846976⟩, ⟨(-80223447 : ℚ) / 1152921504606846976, (20055861 : ℚ) / 288230376151711744⟩], ![⟨(-17876068789 : ℚ) / 576460752303423488, (17876068583 : ℚ) / 576460752303423488⟩, ⟨(-2145697187 : ℚ) / 1152921504606846976, (536424295 : ℚ) / 288230376151711744⟩, ⟨(-669658411 : ℚ) / 576460752303423488, (669658411 : ℚ) / 576460752303423488⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state50, box50⟩

end ABCFlow.Leg2Tangent.Q3

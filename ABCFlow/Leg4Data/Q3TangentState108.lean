/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-218174109701 : ℚ) / 576460752303423488, (218174108179 : ℚ) / 576460752303423488⟩, ⟨(-70681342215 : ℚ) / 288230376151711744, (70681342217 : ℚ) / 288230376151711744⟩, ⟨(-163282578657 : ℚ) / 1152921504606846976, (163282578657 : ℚ) / 1152921504606846976⟩], ![⟨(-3572480617891 : ℚ) / 1152921504606846976, (893120154961 : ℚ) / 288230376151711744⟩, ⟨(-1983542182511 : ℚ) / 1152921504606846976, (247942772815 : ℚ) / 144115188075855872⟩, ⟨(-1081424199431 : ℚ) / 1152921504606846976, (1081424199429 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state108, box108⟩

end ABCFlow.Leg4Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-1069224833 : ℚ) / 576460752303423488, (2138450327 : ℚ) / 1152921504606846976⟩, ⟨(-896366265 : ℚ) / 1152921504606846976, (224091567 : ℚ) / 288230376151711744⟩, ⟨(-749454763 : ℚ) / 1152921504606846976, (93681845 : ℚ) / 144115188075855872⟩], ![⟨(-111727536723 : ℚ) / 1152921504606846976, (27931883785 : ℚ) / 288230376151711744⟩, ⟨(-10848143227 : ℚ) / 1152921504606846976, (2712035803 : ℚ) / 288230376151711744⟩, ⟨(-2157495905 : ℚ) / 288230376151711744, (8629983617 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state57, box57⟩

end ABCFlow.Leg3Tangent.Q3

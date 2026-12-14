/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-160412053027 : ℚ) / 288230376151711744, (641648215429 : ℚ) / 1152921504606846976⟩, ⟨(-367507739961 : ℚ) / 1152921504606846976, (45938467495 : ℚ) / 144115188075855872⟩, ⟨(-86727247209 : ℚ) / 576460752303423488, (173454494419 : ℚ) / 1152921504606846976⟩], ![⟨(-2452415684641 : ℚ) / 576460752303423488, (4904831372809 : ℚ) / 1152921504606846976⟩, ⟨(-2431935284299 : ℚ) / 1152921504606846976, (2431935284265 : ℚ) / 1152921504606846976⟩, ⟨(-541623324569 : ℚ) / 576460752303423488, (541623324577 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state106, box106⟩

end ABCFlow.Leg7Tangent.Q2

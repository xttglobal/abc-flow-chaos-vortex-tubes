/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State65
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-13061343839 : ℚ) / 144115188075855872, (104490749369 : ℚ) / 1152921504606846976⟩, ⟨(-19579392529 : ℚ) / 288230376151711744, (39158785055 : ℚ) / 576460752303423488⟩, ⟨(-36151529491 : ℚ) / 576460752303423488, (72303058983 : ℚ) / 1152921504606846976⟩], ![⟨(-765333320015 : ℚ) / 288230376151711744, (382666659735 : ℚ) / 144115188075855872⟩, ⟨(-22981977789 : ℚ) / 36028797018963968, (367711644623 : ℚ) / 576460752303423488⟩, ⟨(-673902643457 : ℚ) / 1152921504606846976, (336951321727 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨M0QuadraticTrace.state65, box65⟩

end ABCFlow.M0QuadraticTangentTrace

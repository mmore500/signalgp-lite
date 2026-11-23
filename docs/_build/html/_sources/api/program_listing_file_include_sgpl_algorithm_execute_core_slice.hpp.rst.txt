
.. _program_listing_file_include_sgpl_algorithm_execute_core_slice.hpp:

Program Listing for File execute_core_slice.hpp
===============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_algorithm_execute_core_slice.hpp>` (``include/sgpl/algorithm/execute_core_slice.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_ALGORITHM_EXECUTE_CORE_SLICE_HPP_INCLUDE
   #define SGPL_ALGORITHM_EXECUTE_CORE_SLICE_HPP_INCLUDE
   
   #include "execute_core_cycles.hpp"
   
   namespace sgpl {
   
   template<typename Spec>
   inline size_t execute_core_slice(
     sgpl::Core<Spec>& state,
     const sgpl::Program<Spec>& program,
     typename Spec::peripheral_t& peripheral
   ) {
   
     return execute_core_cycles(state, program, peripheral, Spec::switch_steps);
   
   };
   
   template<typename Spec>
   inline size_t execute_core_slice(
     sgpl::Core<Spec>& state,
     const sgpl::Program<Spec>& program
   ) {
   
     using peripheral_t = typename Spec::peripheral_t;
     peripheral_t peripheral;
   
     return execute_core_slice<Spec>(state, program, peripheral);
   
   }
   
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_ALGORITHM_EXECUTE_CORE_SLICE_HPP_INCLUDE

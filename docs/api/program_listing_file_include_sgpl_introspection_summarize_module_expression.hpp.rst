
.. _program_listing_file_include_sgpl_introspection_summarize_module_expression.hpp:

Program Listing for File summarize_module_expression.hpp
========================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_introspection_summarize_module_expression.hpp>` (``include/sgpl/introspection/summarize_module_expression.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_INTROSPECTION_SUMMARIZE_MODULE_EXPRESSION_HPP_INCLUDE
   #define SGPL_INTROSPECTION_SUMMARIZE_MODULE_EXPRESSION_HPP_INCLUDE
   
   #include <algorithm>
   #include <vector>
   
   #include "../hardware/Cpu.hpp"
   #include "../program/Program.hpp"
   #include "../utility/CountingIterator.hpp"
   
   #include "count_cores_with_module_idx.hpp"
   #include "count_modules.hpp"
   
   namespace sgpl {
   
   // index represents module ID, value represents expression count
   template<typename Spec>
   std::vector<size_t> summarize_module_expression(
     const sgpl::Cpu<Spec>& cpu,
     const sgpl::Program<Spec>& program
   ) {
   
     std::vector<size_t> res;
   
     std::transform(
       sgpl::CountingIterator{},
       sgpl::CountingIterator{ sgpl::count_modules<Spec>( program ) },
       std::back_inserter( res ),
       [&](const auto& module_idx){
         return sgpl::count_cores_with_module_idx<Spec>(
           cpu,
           program,
           module_idx
         );
       }
     );
   
     return res;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_INTROSPECTION_SUMMARIZE_MODULE_EXPRESSION_HPP_INCLUDE

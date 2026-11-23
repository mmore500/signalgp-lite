
.. _program_listing_file_include_sgpl_mutate_mutate_copy.hpp:

Program Listing for File mutate_copy.hpp
========================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_mutate_mutate_copy.hpp>` (``include/sgpl/mutate/mutate_copy.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_MUTATE_MUTATE_COPY_HPP_INCLUDE
   #define SGPL_MUTATE_MUTATE_COPY_HPP_INCLUDE
   
   #include <tuple>
   
   #include "../program/Program.hpp"
   
   #include "point_mutate.hpp"
   #include "sequence_mutate_copy.hpp"
   #include "transpose_invert_mutate.hpp"
   
   namespace sgpl {
   
   template<typename Spec, typename Config>
   auto mutate_copy(
     const sgpl::Program<Spec>& original,
     const Config& cfg
   ) {
   
     auto res = sgpl::sequence_mutate_copy(original, cfg);
     auto& [program_copy, num_muts] = res;
   
     num_muts += sgpl::point_mutate(program_copy, cfg);
   
     num_muts += sgpl::transpose_invert_mutate(program_copy, cfg);
   
     return res;
   
   }
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_MUTATE_MUTATE_COPY_HPP_INCLUDE

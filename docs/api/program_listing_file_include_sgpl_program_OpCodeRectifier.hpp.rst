
.. _program_listing_file_include_sgpl_program_OpCodeRectifier.hpp:

Program Listing for File OpCodeRectifier.hpp
============================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_program_OpCodeRectifier.hpp>` (``include/sgpl/program/OpCodeRectifier.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_PROGRAM_OPCODERECTIFIER_HPP_INCLUDE
   #define SGPL_PROGRAM_OPCODERECTIFIER_HPP_INCLUDE
   
   #include <algorithm>
   #include <array>
   #include <cassert>
   #include <numeric>
   
   namespace sgpl {
   
   template<typename Library>
   struct OpCodeRectifier {
   
     std::array< unsigned char, 256> mapper;
   
     OpCodeRectifier() {
   
       // first part of mapper must be 1-1 with instruction codes
       assert( Library::GetSize() && Library::GetSize() <= mapper.size());
       std::iota(
         std::begin(mapper),
         std::begin(mapper) + Library::GetSize(),
         0
       );
   
       // fill the rest of the op codes according to prevalence
       unsigned char op_code{};
       size_t rep_countdown{};
       bool first_time_thru{ true };
       for (
         size_t mapper_idx = Library::GetSize();
         mapper_idx < mapper.size();
         ++mapper_idx
       ) {
   
         if (rep_countdown == 0) {
           ++op_code;
           if (op_code == Library::GetSize()) first_time_thru = false;
           op_code %= Library::GetSize();
           assert( Library::GetOpPrevalence( op_code ) );
           rep_countdown = Library::GetOpPrevalence( op_code ) - first_time_thru;
           if ( rep_countdown == 0 ) { mapper_idx -= first_time_thru; continue; }
         }
   
         mapper[ mapper_idx ] = op_code;
   
         --rep_countdown;
   
       }
   
     }
   
     unsigned char Rectify(const unsigned char oc) const { return mapper[oc]; }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_PROGRAM_OPCODERECTIFIER_HPP_INCLUDE

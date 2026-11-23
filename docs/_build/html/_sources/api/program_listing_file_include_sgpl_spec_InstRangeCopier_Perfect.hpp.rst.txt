
.. _program_listing_file_include_sgpl_spec_InstRangeCopier_Perfect.hpp:

Program Listing for File InstRangeCopier_Perfect.hpp
====================================================

|exhale_lsh| :ref:`Return to documentation for file <file_include_sgpl_spec_InstRangeCopier_Perfect.hpp>` (``include/sgpl/spec/InstRangeCopier_Perfect.hpp``)

.. |exhale_lsh| unicode:: U+021B0 .. UPWARDS ARROW WITH TIP LEFTWARDS

.. code-block:: cpp

   #pragma once
   #ifndef SGPL_SPEC_INSTRANGECOPIER_PERFECT_HPP_INCLUDE
   #define SGPL_SPEC_INSTRANGECOPIER_PERFECT_HPP_INCLUDE
   
   #include <algorithm>
   
   #include "StarterConfig.hpp"
   
   namespace sgpl {
   
   struct InstRangeCopier_Perfect {
   
     template<typename Config=sgpl::StarterConfig>
     explicit InstRangeCopier_Perfect(const Config& cfg={})
     { }
   
     // return additional indels
     template<typename InputIt, typename OutputIt>
     size_t operator()(InputIt first, InputIt last, OutputIt out) const {
       std::copy(first, last, out);
       return 0;
     }
   
   };
   
   } // namespace sgpl
   
   #endif // #ifndef SGPL_SPEC_INSTRANGECOPIER_PERFECT_HPP_INCLUDE

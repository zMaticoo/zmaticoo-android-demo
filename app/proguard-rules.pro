# Release R8: shrinking + optimization + obfuscation.
# Google Play requires each of these to cover at least 25% of DEX for apps
# with >= 10 MB uncompressed DEX (enforced 2027-02-15).
#
# zMaticoo SDK 2.0.7.3+ already ships narrowed consumer keep rules.
# Do not add package-wide keeps. They block shrinking and obfuscation:
#   -keep class com.maticoo.sdk.** { *; }
#   -keep class com.zmaticoo.sdk.** { *; }
#   -keep class com.maticooad.sdk.** { *; }

# Keep line numbers in crash stacks without restoring original source file names.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

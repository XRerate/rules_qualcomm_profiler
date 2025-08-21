package(default_visibility = ["//visibility:public"])

cc_library(
    name = "qprof",
    srcs = [
        "target-la/aarch64/libs/libQualcommProfilerApi.so",
    ],
    hdrs = [
        "include/ArrayStruct.h",
        "include/AssociatedCapabilityStruct.h",
        "include/BatchDbFieldAccessResultStruct.h",
        "include/CapabilityMappingStruct.h",
        "include/CapabilityParamStruct.h",
        "include/ConstantOptionsMapStruct.h",
        "include/DbFieldAccessResultStruct.h",
        "include/FieldDataSetStruct.h",
        "include/FieldDspPmuDataStruct.h",
        "include/FieldParamStruct.h",
        "include/FieldTimestampStruct.h",
        "include/FieldValueStruct.h",
        "include/ProfileFieldStruct.h",
        "include/ProfileMetaLibEnums.h",
        "include/QNetworkServices.h",
        "include/QProfilerApi.h",
        "include/QProfilerCommon.h",
        "include/QProfilerParserCommon.h",
        "include/QUnifiedParserConstants.h",
        "include/QUnifiedParserInterface.h",
        "include/RooflineOperationSubtypeStruct.h",
        "include/RooflineOperationTypeStruct.h",
        "include/sysmon_parser_interface.h",
    ],
    includes = ["include"],
)

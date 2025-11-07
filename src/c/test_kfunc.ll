; ModuleID = 'test-ksyms.c'
source_filename = "test-ksyms.c"
target datalayout = "e-m:e-p:64:64-i64:64-i128:128-n32:64-S128"
target triple = "bpf"

@xdp_test_prog.____fmt = internal constant [20 x i8] c"RX timestamp: %llu\0A\00", align 1, !dbg !0
@_license = dso_local global [4 x i8] c"GPL\00", section "license", align 1, !dbg !30
@llvm.compiler.used = appending global [2 x ptr] [ptr @_license, ptr @xdp_test_prog], section "llvm.metadata"

; Function Attrs: nounwind
define dso_local noundef i32 @xdp_test_prog(ptr noundef %0) #0 section "xdp" !dbg !2 {
  %2 = alloca i64, align 8, !DIAssignID !60
  call void @llvm.dbg.assign(metadata i1 undef, metadata !47, metadata !DIExpression(), metadata !60, metadata ptr %2, metadata !DIExpression()), !dbg !61
  tail call void @llvm.dbg.value(metadata ptr %0, metadata !46, metadata !DIExpression()), !dbg !61
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #5, !dbg !62
  store i64 0, ptr %2, align 8, !dbg !63, !tbaa !64, !DIAssignID !68
  call void @llvm.dbg.assign(metadata i64 0, metadata !47, metadata !DIExpression(), metadata !68, metadata ptr %2, metadata !DIExpression()), !dbg !61
  %3 = call i32 @bpf_xdp_metadata_rx_timestamp(ptr noundef %0, ptr noundef nonnull %2) #5, !dbg !69
  tail call void @llvm.dbg.value(metadata i32 %3, metadata !50, metadata !DIExpression()), !dbg !61
  %4 = icmp eq i32 %3, 0, !dbg !70
  br i1 %4, label %5, label %8, !dbg !72

5:                                                ; preds = %1
  %6 = load i64, ptr %2, align 8, !dbg !73, !tbaa !64
  %7 = call i64 (ptr, i32, ...) inttoptr (i64 6 to ptr)(ptr noundef nonnull @xdp_test_prog.____fmt, i32 noundef 20, i64 noundef %6) #5, !dbg !73
  br label %8, !dbg !76

8:                                                ; preds = %5, %1
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #5, !dbg !77
  ret i32 2, !dbg !78
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare !dbg !79 dso_local i32 @bpf_xdp_metadata_rx_timestamp(ptr noundef, ptr noundef) local_unnamed_addr #2 section ".ksyms"

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.assign(metadata, metadata, metadata, metadata, metadata, metadata) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #4

attributes #0 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!20}
!llvm.module.flags = !{!54, !55, !56, !57, !58}
!llvm.ident = !{!59}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "____fmt", scope: !2, file: !3, line: 18, type: !51, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "xdp_test_prog", scope: !3, file: !3, line: 8, type: !4, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !20, retainedNodes: !45)
!3 = !DIFile(filename: "test-ksyms.c", directory: "/Users/altugbozkurt/Desktop/ebpf-related-work/aya-altug/test-ksyms/src/c", checksumkind: CSK_MD5, checksum: "cfdb0d6cfa047de4f26c4da7bbe105e1")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !7}
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xdp_md", file: !9, line: 6345, size: 192, elements: !10)
!9 = !DIFile(filename: "/usr/include/linux/bpf.h", directory: "", checksumkind: CSK_MD5, checksum: "f69deee4d2e0dcde26fe2e962ebe4a8c")
!10 = !{!11, !15, !16, !17, !18, !19}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !8, file: !9, line: 6346, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u32", file: !13, line: 27, baseType: !14)
!13 = !DIFile(filename: "/usr/include/asm-generic/int-ll64.h", directory: "", checksumkind: CSK_MD5, checksum: "b810f270733e106319b67ef512c6246e")
!14 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "data_end", scope: !8, file: !9, line: 6347, baseType: !12, size: 32, offset: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "data_meta", scope: !8, file: !9, line: 6348, baseType: !12, size: 32, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "ingress_ifindex", scope: !8, file: !9, line: 6350, baseType: !12, size: 32, offset: 96)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "rx_queue_index", scope: !8, file: !9, line: 6351, baseType: !12, size: 32, offset: 128)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "egress_ifindex", scope: !8, file: !9, line: 6353, baseType: !12, size: 32, offset: 160)
!20 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !21, globals: !29, splitDebugInlining: false, nameTableKind: None)
!21 = !{!22}
!22 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "xdp_action", file: !9, line: 6334, baseType: !14, size: 32, elements: !23)
!23 = !{!24, !25, !26, !27, !28}
!24 = !DIEnumerator(name: "XDP_ABORTED", value: 0)
!25 = !DIEnumerator(name: "XDP_DROP", value: 1)
!26 = !DIEnumerator(name: "XDP_PASS", value: 2)
!27 = !DIEnumerator(name: "XDP_TX", value: 3)
!28 = !DIEnumerator(name: "XDP_REDIRECT", value: 4)
!29 = !{!0, !30, !36}
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "_license", scope: !20, file: !3, line: 24, type: !32, isLocal: false, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 32, elements: !34)
!33 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!34 = !{!35}
!35 = !DISubrange(count: 4)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression(DW_OP_constu, 6, DW_OP_stack_value))
!37 = distinct !DIGlobalVariable(name: "bpf_trace_printk", scope: !20, file: !38, line: 177, type: !39, isLocal: true, isDefinition: true)
!38 = !DIFile(filename: "/usr/include/bpf/bpf_helper_defs.h", directory: "", checksumkind: CSK_MD5, checksum: "09cfcd7169c24bec448f30582e8c6db9")
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!40 = !DISubroutineType(types: !41)
!41 = !{!42, !43, !12, null}
!42 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!45 = !{!46, !47, !50}
!46 = !DILocalVariable(name: "ctx", arg: 1, scope: !2, file: !3, line: 8, type: !7)
!47 = !DILocalVariable(name: "timestamp", scope: !2, file: !3, line: 10, type: !48)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "__u64", file: !13, line: 31, baseType: !49)
!49 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!50 = !DILocalVariable(name: "ret", scope: !2, file: !3, line: 11, type: !6)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 160, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 20)
!54 = !{i32 7, !"Dwarf Version", i32 5}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 4}
!57 = !{i32 7, !"frame-pointer", i32 2}
!58 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!59 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!60 = distinct !DIAssignID()
!61 = !DILocation(line: 0, scope: !2)
!62 = !DILocation(line: 10, column: 5, scope: !2)
!63 = !DILocation(line: 10, column: 11, scope: !2)
!64 = !{!65, !65, i64 0}
!65 = !{!"long long", !66, i64 0}
!66 = !{!"omnipotent char", !67, i64 0}
!67 = !{!"Simple C/C++ TBAA"}
!68 = distinct !DIAssignID()
!69 = !DILocation(line: 14, column: 11, scope: !2)
!70 = !DILocation(line: 16, column: 13, scope: !71)
!71 = distinct !DILexicalBlock(scope: !2, file: !3, line: 16, column: 9)
!72 = !DILocation(line: 16, column: 9, scope: !2)
!73 = !DILocation(line: 18, column: 9, scope: !74)
!74 = distinct !DILexicalBlock(scope: !75, file: !3, line: 18, column: 9)
!75 = distinct !DILexicalBlock(scope: !71, file: !3, line: 16, column: 19)
!76 = !DILocation(line: 19, column: 5, scope: !75)
!77 = !DILocation(line: 22, column: 1, scope: !2)
!78 = !DILocation(line: 21, column: 5, scope: !2)
!79 = !DISubprogram(name: "bpf_xdp_metadata_rx_timestamp", scope: !3, file: !3, line: 5, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !85)
!80 = !DISubroutineType(types: !81)
!81 = !{!6, !82, !84}
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 64)
!83 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!85 = !{!86, !87}
!86 = !DILocalVariable(name: "ctx", arg: 1, scope: !79, file: !3, line: 5, type: !82)
!87 = !DILocalVariable(name: "timestamp", arg: 2, scope: !79, file: !3, line: 5, type: !84)

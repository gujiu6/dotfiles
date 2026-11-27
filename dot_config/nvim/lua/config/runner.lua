-- Code Runner 和 Tuna 共用解释器、编译参数及可执行文件目录。
return {
  python = "python3",
  cpp = {
    compiler = "g++",
    flags = { "-std=c++23", "-O2", "-Wall" },
    output_dir = ".Output",
  },
}

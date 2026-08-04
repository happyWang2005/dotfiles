alias v="vi --noplugins"
export DISPLAY=:1
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export SDL_IM_MODULE=fcitx
export GLFW_IM_MODULE=ibus

export QT_SCALE_FACTOR=2 
export QT_AUTO_SCREEN_SCALE_FACTOR=0 
export GDK_SCALE=2 
export GDK_DPI_SCALE=1 

#export XDG_CONFIG_DIRS=$PREFIX/etc/xdg:$PREFIX/etc/:$XDG_CONFIG_DIRS
export XDG_RUNTIME_DIR=$TMPDIR/run
if [ ! -d "$XDG_RUNTIME_DIR" ]; then
  mkdir -p $TMPDIR/run
  chown -R $USER:$USER $TMPDIR/run
  chmod -R 700 $TMPDIR/run
fi


export DOTNET_GCHeapHardLimit=0x1C0000000
#档位,十六进制值,对应大小,适用场景,
#保守稳定,0x100000000,4 GB,小型项目、后台多开APP，优先保证不杀后台、GC不卡顿,
#均衡通用,0x180000000,6 GB,中等规模项目，后台少开APP，兼顾容量与流畅度,
#激进上限,0x1C0000000,7 GB,大型项目专用，后台清空其他APP，不建议再往上加

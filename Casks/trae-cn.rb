cask "trae-cn" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "2.3.108162"
  sha256 arm:          "e72ac6f7d9a515472d64cc23c295cc33c008573b177375c32ef05782fd38ef81",
         intel:        "92571efc391c5cf7265dd77937f14fdf3559fc7a86471a59f505564b97749a90",
         arm64_linux:  "3684ba50da38517278675f196463dba5c75265cbbd21d95f5f36167c02edb422",
         x86_64_linux: "3e890e352fb2ab1dba6148a7c52cae2b315a9481e0c782d9680f7e89d1b7691d"

  on_macos do
    desc "Adaptive AI IDE"

    depends_on macos: :monterey

    app "Trae CN.app"

    uninstall launchctl: "cn.trae.ShipIt",
              quit:      "cn.trae.app"

    zap trash: [
      "~/.trae-cn",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/cn.trae.app.sfl*",
      "~/Library/Application Support/Trae CN",
      "~/Library/Caches/cn.trae.app",
      "~/Library/Caches/cn.trae.ShipIt",
      "~/Library/HTTPStorages/cn.trae.app",
      "~/Library/Preferences/ByHost/cn.trae.ShipIt.*.plist",
      "~/Library/Preferences/cn.trae.app.helper.plist",
      "~/Library/Preferences/cn.trae.app.plist",
      "~/Library/Saved Application State/cn.trae.app.savedState",
    ]
  end
  on_linux do
    desc "Adaptive AI IDE"

    binary "bin/trae-cn"
    bash_completion "#{staged_path}/resources/completions/bash/trae-cn"
    zsh_completion  "#{staged_path}/resources/completions/zsh/_trae-cn"
    # FIXME: official casks require those from upstream rather then someone imagine
    # those, so we have those here, thanks to ublue taps on bazzite
    desktop_file = "#{staged_path}/trae-cn.desktop"
    url_handler_desktop_file = "#{staged_path}/trae-cn-url-handler.desktop"
    artifact desktop_file,
             target: "#{Dir.home}/.local/share/applications/trae-cn.desktop"
    artifact url_handler_desktop_file,
             target: "#{Dir.home}/.local/share/applications/trae-cn-url-handler.desktop"

    preflight_steps do
      mkdir_p "~/.local/share/applications"
      write_file "{{staged_path}}/trae-cn.desktop", <<~EOS
        [Desktop Entry]
        Name=Trae CN
        Comment=Adaptive AI IDE
        GenericName=Text Editor
        Exec={{HOMEBREW_PREFIX}}/bin/trae-cn %F
        Icon={{staged_path}}/resources/app/resources/linux/code.png
        Type=Application
        StartupNotify=false
        StartupWMClass=Code
        Categories=TextEditor;Development;IDE;
        MimeType=application/x-code-workspace;
        Actions=new-empty-window;
        Keywords=trae-cn;

        [Desktop Action new-empty-window]
        Name=New Empty Window
        Name[cs]=Nové prázdné okno
        Name[de]=Neues leeres Fenster
        Name[es]=Nueva ventana vacía
        Name[fr]=Nouvelle fenêtre vide
        Name[it]=Nuova finestra vuota
        Name[ja]=新しい空のウィンドウ
        Name[ko]=새 빈 창
        Name[ru]=Новое пустое окно
        Name[zh_CN]=新建空窗口
        Name[zh_TW]=開新空視窗
        Exec={{HOMEBREW_PREFIX}}/bin/trae-cn --new-window %F
        Icon={{staged_path}}/resources/app/resources/linux/code.png
      EOS
      write_file "{{staged_path}}/trae-cn-url-handler.desktop", <<~EOS
        [Desktop Entry]
        Name=Trae CN - URL Handler
        Comment=Adaptive AI IDE
        GenericName=Text Editor
        Exec={{HOMEBREW_PREFIX}}/bin/code --open-url %U
        Icon={{staged_path}}/resources/app/resources/linux/code.png
        Type=Application
        NoDisplay=true
        StartupNotify=true
        Categories=Utility;TextEditor;Development;IDE;
        MimeType=x-scheme-handler/trae-cn;
        Keywords=trae-cn;
      EOS
    end

    zap trash: [
      "~/.config/Trae CN",
      "~/.local/share/Trae CN",
      "~/.trae-cn",
    ]
  end

  url "https://lf-cdn.trae.com.cn/obj/trae-com-cn/pkg/app/releases/stable/#{version}/#{os}/TRAE_CN-#{os}-#{arch}.#{url_end}"
  name "Trae CN"
  homepage "https://www.trae.com.cn/"

  livecheck do
    url "https://api.trae.ai/icube/api/v1/native/version/trae/cn/latest"
    strategy :json do |json|
      entry = json.dig("data", "manifest", os, "download", 0)
      next if entry.nil?

      entry.values.filter_map { |url| url[%r{/stable/([^/]+)/}, 1] }.first
    end
  end

  auto_updates true
end

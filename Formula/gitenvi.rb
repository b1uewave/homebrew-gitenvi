# Formula/gitenvi.rb

class Gitenvi < Formula
  # 專案的簡短描述，會顯示在 `brew info` 中
  desc "Git/SSH multi-account manager for professionals"
  
  # 專案的主頁，通常是 GitHub 倉庫地址
  homepage "https://github.com/b1uewave/gitenvi"
  
  # 授權類型
  license "MIT"

  # --- 重要：發佈新版本時需要更新這裡 ---
  # 指向您 gitenvi 倉庫 v0.1.0 release 的原始碼壓縮檔 URL
  # 您需要在 gitenvi 倉庫中建立一個名為 "v0.1.0" 的 tag 和 release
  url "https://github.com/b1uewave/gitenvi/archive/refs/tags/v0.1.0.tar.gz"
  
  # 上述壓縮檔的 SHA256 校驗碼，用來確保下載的檔案是安全的
  # 您可以透過指令 `shasum -a 256 v0.1.0.tar.gz` 來計算
  sha256 "PASTE_THE_SHA256_CHECKSUM_HERE"
  # -----------------------------------------

  # 定義這個工具的依賴，這裡是 git
  depends_on "git"

  def install
    # `install` 區塊定義了安裝步驟
    
    # 將 `bin/` 目錄下的 gitenvi 執行檔安裝到 Homebrew 的 bin 目錄下
    # 這樣使用者就可以在任何地方直接執行 `gitenvi` 指令
    bin.install "bin/gitenvi"
    
    # `libexec` 是一個標準的目錄，用來存放主執行檔所依賴的其他所有檔案（函式庫、模板等）
    # 這樣可以保持 bin 目錄的乾淨
    libexec.install "libexec", "templates", "config.example.json"
  end

  def caveats
    # `caveats` 定義了安裝完成後顯示給使用者的提示訊息
    <<~EOS
      ✅ gitenvi 安裝完成！

      感謝您安裝 gitenvi。第一次使用，請執行以下指令來初始化您的個人設定：
        gitenvi setup

      它會引導您在 ~/.config/gitenvi/ 目錄下建立一份 config.json 檔案。
      請根據您的實際情況填寫該檔案。
    EOS
  end

  test do
    # `test` 區塊定義了當執行 `brew test gitenvi` 時會運行的測試
    
    # 這裡我們做一個簡單的測試：
    # 確保執行 `gitenvi` 指令時，輸出中包含我們預期的歡迎訊息
    assert_match "歡迎使用 gitenvi", shell_output("#{bin}/gitenvi")
  end
end

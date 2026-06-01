cd /content
git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git
export PATH="$PATH:/content/depot_tools"


fetch --nohooks --no-history chromium

cd /content/src
git fetch origin refs/tags/148.0.7778.168 --depth=1
git checkout FETCH_HEAD


gclient sync --with_branch_heads --with_tags --nohooks
gclient runhooks

# 2. سحب المشروع من جيت هاب
git clone https://github.com/amrlith/content.git src
cd src

# 3. تحميل الـ Depot Tools (اللازمة للبناء)
git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git
export PATH=$PATH:/content/src/depot_tools


# 4. مزامنة بقية ملفات الكروميوم (هذه خطوة هامة)
gclient sync --no-history --shallow

# 5. إنشاء إعدادات البناء (GN)
gn gen out/Default

# 6. بناء المشروع (البدء الفعلي)
autoninja -C out/Default chrome

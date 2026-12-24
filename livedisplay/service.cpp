// SPDX-License-Identifier: Apache-2.0

#include <android/binder_manager.h>
#include <android/binder_process.h>
#include <livedisplay/sysfs/DualStateMode.h>
#include <livedisplay/sysfs/SunlightEnhancement.h>

#include <cstdlib>
#include <string>

using aidl::vendor::lineage::livedisplay::sysfs::AdaptiveBacklight;
using aidl::vendor::lineage::livedisplay::sysfs::SunlightEnhancement;

template <typename Mode>
static bool registerPanelMode() {
    // The upstream constructors open their sysfs nodes immediately.
    const auto instance = std::string(Mode::descriptor) + "/default";
    if (!AServiceManager_isDeclared(instance.c_str())) {
        return false;
    }
    auto service = ndk::SharedRefBase::make<Mode>();
    return AServiceManager_addService(service->asBinder().get(), instance.c_str()) == STATUS_OK;
}

int main() {
    ABinderProcess_setThreadPoolMaxThreadCount(0);
    if (!registerPanelMode<AdaptiveBacklight>() && !registerPanelMode<SunlightEnhancement>()) {
        return EXIT_FAILURE;
    }
    ABinderProcess_joinThreadPool();
    return EXIT_FAILURE;
}

\
#import <Foundation/Foundation.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

/*
 SmoothRender 1.2 — conservative frame-pacing guard.

 iPhone 7 has a 60 Hz display (one refresh every ~16.67 ms).
 This tweak caps CADisplayLink requests above 60 FPS. It intentionally
 does NOT force 60 FPS, alter 30 FPS requests, add artificial delays,
 or run a competing display link. Those techniques can make frame pacing
 worse and increase heat/battery use.

 This cannot remove stutter caused by CPU/GPU load, thermal throttling,
 memory pressure, storage, or a game's own frame scheduler.
*/

static void (*sr_originalSetPreferredFPS)(CADisplayLink *, SEL, NSInteger);

static void sr_setPreferredFPS(CADisplayLink *link, SEL selector, NSInteger fps) {
    if (fps > 60) {
        fps = 60;
    }
    sr_originalSetPreferredFPS(link, selector, fps);
}

%ctor {
    @autoreleasepool {
        Class cls = objc_getClass("CADisplayLink");
        SEL selector = @selector(setPreferredFramesPerSecond:);
        Method method = cls ? class_getInstanceMethod(cls, selector) : NULL;

        if (method) {
            IMP original = method_getImplementation(method);
            sr_originalSetPreferredFPS =
                (void (*)(CADisplayLink *, SEL, NSInteger))original;

            method_setImplementation(method, (IMP)sr_setPreferredFPS);
            NSLog(@"[SmoothRender] Frame-pacing guard active; max request 60 FPS.");
        } else {
            NSLog(@"[SmoothRender] Display-link API unavailable; no override installed.");
        }
    }
}

#import <Foundation/Foundation.h>

@interface Person : NSObject
@property (nonatomic, strong) NSString *name;
- (void)sayHello;
@end

@implementation Person
- (void)sayHello {
  NSLog(@"Hello, %@", self.name);
}
@end

int main(void) {
  @autoreleasepool {
    Person *p = [[Person alloc] init];
    [p sayHello];
  }
  return 0;
}

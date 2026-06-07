#import <Foundation/Foundation.h>

@protocol Speaker
- (void)speak;
@end

@interface Person : NSObject <Speaker>
@property NSString *name;
+ (instancetype)withName:(NSString *)name;
@end

@implementation Person
+ (instancetype)withName:(NSString *)name {
   return [[self alloc] init].name = name;
}
- (void)speak {
   NSLog(@"%@ says hello", self.name);
}
@end

int main(void) {
   id<Speaker> p = [Person withName:@"Alice"];
   [p speak];
   return 0;
}

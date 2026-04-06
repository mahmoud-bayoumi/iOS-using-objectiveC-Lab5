//
//  Product.m
//  ProductsAppUsingWebService
//
//  Created by Bayoumi on 02/04/2026.
//

#import "Product.h"

@implementation Product

- (instancetype)initWithDictionary:(NSDictionary *)dict {
    self = [super init];
    if (self) {
        _title = dict[@"title"];
        _thumbnailURL = dict[@"thumbnail"];
    }
    return self;
}

@end

//
//  ProductsTableViewController.m
//  ProductsAppUsingWebService
//
//  Created by Bayoumi on 02/04/2026.
//

#import "ProductsTableViewController.h"
#import "Product.h"

@interface ProductsTableViewController ()

@property (nonatomic, strong) NSMutableArray<Product *> *products;

@end

@implementation ProductsTableViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.title = @"Products";
    self.products = [NSMutableArray array];
    
    [self fetchProducts];
}


- (void)fetchProducts {
    
    NSURL *url = [NSURL URLWithString:@"https://dummyjson.com/products"];
    
    NSURLSessionDataTask *task = [[NSURLSession sharedSession]
        dataTaskWithURL:url
        completionHandler:^(NSData *data,
                            NSURLResponse *response,
                            NSError *error) {
        
        if (error || !data) {
            NSLog(@"Error: %@", error.localizedDescription);
            return;
        }
        
        NSDictionary *json = [NSJSONSerialization
                              JSONObjectWithData:data
                              options:0
                              error:nil];
        
        NSArray *productArray = json[@"products"];
        
        for (NSDictionary *dict in productArray) {
            Product *p = [[Product alloc] initWithDictionary:dict];
            [self.products addObject:p];
        }
        // reload table data in background thread
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.tableView reloadData];
        });
    }];
    
    [task resume];
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView
  numberOfRowsInSection:(NSInteger)section {
    return self.products.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView
         cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *cell = [tableView
                             dequeueReusableCellWithIdentifier:@"ProductCell"
                             forIndexPath:indexPath];
    
    Product *product = self.products[indexPath.row];
    
    cell.textLabel.text = product.title;
    cell.imageView.image = nil;
    
    NSURL *imgURL = [NSURL URLWithString:product.thumbnailURL];
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        NSData *imgData = [NSData dataWithContentsOfURL:imgURL];
        
        dispatch_async(dispatch_get_main_queue(), ^{
            cell.imageView.image = [UIImage imageWithData:imgData];
            [cell setNeedsLayout];
        });
    });
    
    return cell;
}

@end
